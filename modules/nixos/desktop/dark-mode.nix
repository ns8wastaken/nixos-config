# System-wide dark mode, layered so (almost) every toolkit picks it up:
#   sessionVariables   -> Hyprland
#   dconf color-scheme -> GTK4/libadwaita, and via xdg-desktop-portal-gtk the
#                         org.freedesktop.appearance setting read by Electron,
#                         Chromium, Firefox/Zen and Qt 6.5+
#   adw-gtk3-dark      -> legacy GTK3 apps (matches libadwaita's look)
#   adwaita-dark style -> Qt5/Qt6 apps
#   Flatpak theme      -> sandboxed GTK3 apps
# Per-user files (~/.config/gtk-3.0/settings.ini, `gsettings set ...`) override these.
{
  pkgs,
  lib,
  ...
}: let
  gtkTheme = "adw-gtk3-dark";
  iconTheme = "Papirus-Dark";
  cursor = {
    name = "Bibata-Modern-Classic";
    size = 24;
    package = pkgs.bibata-cursors;
  };
in {
  environment.systemPackages = with pkgs; [
    adw-gtk3
    papirus-icon-theme
    cursor.package
  ];

  # X11, XWayland and Hyprland
  environment.sessionVariables = {
    XCURSOR_THEME = cursor.name;
    XCURSOR_SIZE = toString cursor.size;
    HYPRCURSOR_THEME = cursor.name;
    HYPRCURSOR_SIZE = toString cursor.size;
  };

  # GTK4 / libadwaita + portal color-scheme
  programs.dconf = {
    enable = true;
    profiles.user.databases = [
      {
        settings."org/gnome/desktop/interface" = {
          color-scheme = "prefer-dark";
          gtk-theme = gtkTheme;
          icon-theme = iconTheme;
          cursor-theme = cursor.name;
          cursor-size = lib.gvariant.mkInt32 cursor.size;
        };
      }
    ];
  };

  # GTK3 fallback for apps that don't read dconf
  environment.etc."xdg/gtk-3.0/settings.ini".text = ''
    [Settings]
    gtk-application-prefer-dark-theme=1
    gtk-theme-name=${gtkTheme}
    gtk-icon-theme-name=${iconTheme}
    gtk-cursor-theme=${cursor.name}
    gtk-cursor-size=${toString cursor.size}
  '';

  # Qt5 / Qt6
  qt = {
    enable = true;
    platformTheme = "gnome";
    style = "adwaita-dark";
  };

  # Dark GTK3 theme inside Flatpak sandboxes
  services.flatpak.packages = ["org.gtk.Gtk3theme.adw-gtk3-dark"];
}
