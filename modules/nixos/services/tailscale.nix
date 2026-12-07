{...}: let
  port = 41641;
in {
  services.tailscale = {
    enable = true;
    inherit port;
    permitCertUid = "caddy";
  };

  networking.firewall = {
    enable = true;
    allowedUDPPorts = [port];
  };
}
