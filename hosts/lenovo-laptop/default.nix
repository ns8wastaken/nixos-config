{...}: {
  imports = [
    ../../modules/nixos/cachyos-performance.nix
    ../../modules/nixos/hyprland.nix
    ../../modules/nixos/nvidia.nix
    ../../modules/nixos/pipewire.nix
    ../../modules/nixos/steam.nix
    ../../modules/nixos/fonts.nix
  ];

  environment.defaultPackages = [];

  system.stateVersion = "24.11";
}
