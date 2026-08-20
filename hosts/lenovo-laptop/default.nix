{pkgs, ...}: {
  imports = [
    ../../modules/nixos/cachyos-performance.nix
    ../../modules/nixos/hyprland.nix
    ../../modules/nixos/nvidia.nix
    ../../modules/nixos/pipewire.nix
    ../../modules/nixos/steam.nix
    ../../modules/nixos/fonts.nix
  ];

  programs.spicetify = {
    enable = true;

    enabledExtensions = with pkgs.spicetify.extensions; [
      adblock
      hidePodcasts
      shuffle # shuffle+ (special characters are sanitized out of extension names)
      simpleBeautifulLyrics
    ];
    enabledCustomApps = with pkgs.spicetify.apps; [
      newReleases
      ncsVisualizer
    ];
    enabledSnippets = with pkgs.spicetify.snippets; [
      pointer
    ];

    # theme = pkgs.spicetify.themes.defaultDynamic;
    # theme = pkgs.spicetify.themes.hazy;
    theme = pkgs.spicetify.themes.text;
  };

  environment.defaultPackages = [];

  system.stateVersion = "24.11";
}
