{pkgs, ...}: {
  # Requires NetworkManager with wpa_supplicant (DO NOT use iwd for Miracast),
  # plus PipeWire and the Hyprland portal (see ./pipewire.nix and ./hyprland.nix).

  # Enable Avahi Daemon for mDNS network discovery
  services.avahi = {
    enable = true;
    nssmdns4 = true;
    openFirewall = true; # Automatically opens UDP 5353
  };

  # Open Firewall ports required by Miracast/Wi-Fi Direct
  networking.firewall = {
    enable = true;
    trustedInterfaces = ["p2p-wl+"];
    allowedTCPPorts = [7236 7250 1701];
    allowedUDPPorts = [5353 7236];
  };

  # Install the Linux Miracast app
  environment.systemPackages = [
    pkgs.gnome-network-displays
  ];
}
