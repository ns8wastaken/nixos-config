{pkgs, ...}: {
  my = {
    hardware = {
      nvidia.enable = true;
      intelGpu.enable = true;
      cachyosPerformance.enable = true;
    };

    gaming.enable = true;

    services = {
      tailscale.enable = true;
      vaultwarden.enable = true;
    };
  };

  # Nvidia PRIME bus IDs for this machine (find with `lspci | grep -E 'VGA|3D'`)
  hardware.nvidia.prime = {
    offload.enable = true;
    # offload.enableOffloadCmd = true;   # gives the `nvidia-offload <app>` command
    intelBusId = "PCI:0:2:0";
    nvidiaBusId = "PCI:2:0:0";
  };

  services.udev.extraRules = ''
    # ATK Ghost Extreme mouse usb access
    SUBSYSTEM=="usb", ATTR{idVendor}=="373b", MODE="0666", TAG+="uaccess"
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="373b", MODE="0666", TAG+="uaccess"
  '';

  # VIA keyboard configurator (package ships its own hidraw udev rules)
  services.udev.packages = [pkgs.via];
  environment.systemPackages = [pkgs.via];

  system.stateVersion = "24.11";
}
