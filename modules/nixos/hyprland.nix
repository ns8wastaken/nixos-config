{pkgs, ...}: {
  programs.hyprland.enable = true;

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
}
