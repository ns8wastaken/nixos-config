# Tailscale VPN; also hands TLS certs to Caddy (see ./vaultwarden.nix)
{
  config,
  lib,
  ...
}: let
  cfg = config.my.services.tailscale;
  port = 41641;
in {
  options.my.services.tailscale = {
    enable = lib.mkEnableOption "Tailscale";

    tailnetName = lib.mkOption {
      type = lib.types.str;
      default = "beagle-rainbow.ts.net";
      description = "MagicDNS suffix of the tailnet, used to build this host's FQDN.";
    };
  };

  config = lib.mkIf cfg.enable {
    services.tailscale = {
      enable = true;
      inherit port;
      permitCertUid = "caddy";
    };

    networking.firewall = {
      enable = true;
      allowedUDPPorts = [port];
    };
  };
}
