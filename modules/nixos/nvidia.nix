{pkgs, ...}: {
  # Load Nvidia driver for Xorg and Wayland
  services.xserver.videoDrivers = ["nvidia"];

  hardware = {
    graphics = {
      enable = true;
      enable32Bit = true; # Required for 32-bit Steam games

      extraPackages = with pkgs; [
        intel-media-driver
      ];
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

      prime = {
        # idk what this is ngl
        intelBusId = "PCI:0:2:0";
        nvidiaBusId = "PCI:2:0:0";

        offload = {
          enable = true;
          enableOffloadCmd = true;
        };
      };
    };
  };

  # Useful environment variables for Wayland + Nvidia
  # environment.sessionVariables = {
  #   LIBVA_DRIVER_NAME = "nvidia";
  #   XDG_SESSION_TYPE = "wayland";
  #   GBM_BACKEND = "nvidia-drm";
  #   __GLX_VENDOR_LIBRARY_NAME = "nvidia";
  # };
}
