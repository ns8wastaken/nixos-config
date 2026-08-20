{...}: {
  imports = [
    ../../modules/nixos/cachyos-performance.nix
    ../../modules/nixos/hyprland.nix
    ../../modules/nixos/nvidia.nix
    ../../modules/nixos/pipewire.nix
    ../../modules/nixos/steam.nix
    ../../modules/nixos/fonts.nix
  ];

  # programs.spicetify =
  # let
  #   spicePkgs = inputs.spicetify-nix.legacyPackages.${pkgs.stdenv.hostPlatform.system};
  # in
  # {
  #   enable = true;
  #
  #   enabledExtensions = with spicePkgs.extensions; [
  #     adblock
  #     hidePodcasts
  #     shuffle # shuffle+ (special characters are sanitized out of extension names)
  #   ];
  #   enabledCustomApps = with spicePkgs.apps; [
  #     newReleases
  #     ncsVisualizer
  #   ];
  #   enabledSnippets = with spicePkgs.snippets; [
  #     rotatingCoverart
  #     pointer
  #   ];
  #
  #   theme = spicePkgs.themes.catppuccin;
  #   colorScheme = "mocha";
  # };

  environment.defaultPackages = [];

  system.stateVersion = "24.11";
}
