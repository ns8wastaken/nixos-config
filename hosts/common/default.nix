{...}: {
  imports = [
    ../../modules/nixos/core
  ];

  time.timeZone = "Europe/Rome";
  i18n.defaultLocale = "en_US.UTF-8";

  # Networking
  networking.networkmanager.enable = true;

  # Security & elevation
  security.polkit.enable = true;

  # Bootloader setup
  boot.loader = {
    systemd-boot.enable = true;
    efi.canTouchEfiVariables = true;
  };

  zramSwap = {
    enable = true;
    algorithm = "zstd";
    memoryPercent = 50;
  };

  environment.defaultPackages = [];

  nix.settings.experimental-features = ["nix-command" "flakes"];
}
