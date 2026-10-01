{pkgs, ...}: {
  imports = [
    ../../modules/nixos/cachyos-performance.nix
    ../../modules/nixos/hyprland.nix
    ../../modules/nixos/nvidia.nix
    ../../modules/nixos/pipewire.nix
    ../../modules/nixos/steam.nix
    ../../modules/nixos/fonts.nix
    ../../modules/nixos/vaultwarden.nix
    ../../modules/nixos/bluetooth.nix
    ../../modules/nixos/miracast.nix
  ];

  i18n = {
    supportedLocales = [
      "en_US.UTF-8/UTF-8"
      "zh_CN.UTF-8/UTF-8"
    ];

    inputMethod = {
      enable = true;
      type = "ibus";
      ibus = {
        waylandFrontend = true;
        engines = [pkgs.ibus-engines.libpinyin];
      };
    };
  };

  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
  };

  services.gnome.gnome-keyring.enable = true;

  programs.fish.enable = true;

  programs.spicetify = {
    enable = true;

    enabledExtensions = with pkgs.spicetify.extensions; [
      adblock
      hidePodcasts
      shuffle # shuffle+ (special characters are sanitized out of extension names)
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

  services.udev.extraRules = ''
    # ATK Ghost Extreme mouse usb access
    SUBSYSTEM=="usb", ATTR{idVendor}=="373b", MODE="0666", TAG+="uaccess"
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="373b", MODE="0666", TAG+="uaccess"
  '';

  environment.defaultPackages = [];

  system.stateVersion = "24.11";
}
