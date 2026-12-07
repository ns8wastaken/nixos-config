{pkgs, ...}: {
  programs.uwsm.enable = true;

  programs.hyprland = {
    enable = true;
    xwayland.enable = true;
    withUWSM = true;
  };

  programs.ydotool.enable = true;
  programs.gpu-screen-recorder.enable = true;

  services.gnome.gnome-keyring.enable = true;

  # Wayland Runtime Environment & System Utilities
  environment = {
    systemPackages = with pkgs; [
      kitty
      wl-clipboard # Command-line copy/paste tool (wl-copy, wl-paste)
      hyprpicker # Color picker tool for Hyprland
    ];

    # Hint Electron apps to use Wayland natively
    sessionVariables = {
      NIXOS_OZONE_WL = "1";
      ELECTRON_OZONE_PLATFORM_HINT = "wayland";
    };
  };

  xdg.portal = {
    enable = true;
    extraPortals = [
      pkgs.xdg-desktop-portal-hyprland
      pkgs.xdg-desktop-portal-gtk
    ];
  };
}
