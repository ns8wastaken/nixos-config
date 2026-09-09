{pkgs, ...}: {
  # Enable Avahi Daemon for mDNS network discovery
  services.avahi = {
    enable = true;
    nssmdns4 = true;
    openFirewall = true; # Automatically opens UDP 5353
  };

  # Enable NetworkManager with wpa_supplicant (Default, DO NOT use iwd for Miracast)
  networking.networkmanager.enable = true;

  # Open Firewall ports required by Miracast/Wi-Fi Direct
  networking.firewall = {
    enable = true;
    trustedInterfaces = ["p2p-wl+"];
    allowedTCPPorts = [7236 7250 1701];
    allowedUDPPorts = [5353 7236];
  };

  # Ensure PipeWire and Hyprland Desktop Portals are active
  programs.hyprland.enable = true;
  xdg.portal = {
    enable = true;
    extraPortals = [pkgs.xdg-desktop-portal-hyprland];
  };

  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    pulse.enable = true;
  };

  # Install the Linux Miracast app
  environment.systemPackages = [
    pkgs.gnome-network-displays
  ];
}
