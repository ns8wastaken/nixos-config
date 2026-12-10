# NVIDIA dGPU with PRIME offload. Bus IDs are set per host (hosts/<name>/default.nix).
{
  config,
  lib,
  pkgs,
  ...
}: let
  cfg = config.my.hardware.nvidia;
in {
  options.my.hardware.nvidia.enable = lib.mkEnableOption "NVIDIA GPU with PRIME offload";

  config = lib.mkIf cfg.enable {
    # Load Nvidia driver for Xorg and Wayland
    services.xserver.videoDrivers = ["nvidia"];

    hardware = {
      graphics = {
        enable = true;
        enable32Bit = true; # Required for 32-bit Steam games
      };

      nvidia = {
        package = pkgs.nvidia_cachyos-lto;

        # Modesetting is required for Wayland compositors
        modesetting.enable = true;

        # Nvidia power management. Experimental, and can cause sleep/suspend issues.
        # Enable if you experience problems waking up from sleep.
        powerManagement.enable = false;

        # Fine-grained power management. Turns off GPU when not in use.
        # Experimental and only works on Turing or newer GPUs
        powerManagement.finegrained = true;

        # Use the NVidia open source kernel module (not to be confused with nouveau)
        # Recommended (or necessary) for Turing or newer GPUs.
        open = true;

        # Enable the Nvidia settings menu (nvidia-settings)
        nvidiaSettings = true;

        prime.offload = {
          enable = true;
          enableOffloadCmd = true;
        };
      };
    };
  };
}
