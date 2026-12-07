{...}: {
  imports = [
    ../../modules/nixos
  ];

  # Nvidia PRIME bus IDs for this machine (find with `lspci | grep -E 'VGA|3D'`)
  hardware.nvidia.prime = {
    intelBusId = "PCI:0:2:0";
    nvidiaBusId = "PCI:2:0:0";
  };

  services.udev.extraRules = ''
    # ATK Ghost Extreme mouse usb access
    SUBSYSTEM=="usb", ATTR{idVendor}=="373b", MODE="0666", TAG+="uaccess"
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="373b", MODE="0666", TAG+="uaccess"
  '';

  system.stateVersion = "24.11";
}
