{
  pkgs,
  inputs,
  lib,
  ...
}: {
  imports = [
    ./nh.nix
  ];

  nixpkgs = {
    overlays = import ../../overlays {inherit inputs lib;};
    config.allowUnfree = true;
  };

  time.timeZone = "UTC";
  i18n.defaultLocale = "en_US.UTF-8";

  # Networking
  networking.networkmanager.enable = true;

  # Security & Elevation
  security.polkit.enable = true;

  # Bootloader setup
  boot.loader = {
    systemd-boot.enable = true;
    efi.canTouchEfiVariables = true;
  };

  # Modern RAM Swap optimization
  zramSwap = {
    enable = true;
    algorithm = "zstd";
    memoryPercent = 50;
  };

  # Nix command & experimental features
  nix.settings.experimental-features = ["nix-command" "flakes"];

  system.stateVersion = "24.11";
}
