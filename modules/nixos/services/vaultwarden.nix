# Served over Tailscale (see ./tailscale.nix) via Caddy
{config, ...}: let
  tailnetName = "beagle-rainbow.ts.net";
  hostDomain = "${config.networking.hostName}.${tailnetName}";

  bindAddress = "127.0.0.1";
  rocketPort = 8222;
in {
  services.vaultwarden = {
    enable = true;
    dbBackend = "sqlite";

    config = {
      DATA_FOLDER = "/var/lib/vaultwarden";
      DATABASE_URL = "sqlite:///var/lib/vaultwarden/db.sqlite3";

      DOMAIN = "https://${hostDomain}";

      ROCKET_ADDRESS = bindAddress;
      ROCKET_PORT = rocketPort;

      SIGNUPS_ALLOWED = false;
      INVITATIONS_ALLOWED = false;
      SHOW_PASSWORD_HINT = false;
    };
  };

  services.caddy = {
    enable = true;
    dataDir = "/var/lib/caddy";

    globalConfig = ''
      default_bind 127.0.0.1
      auto_https disable_redirects
    '';

    virtualHosts."${hostDomain}" = {
      extraConfig = ''
        encode zstd gzip

        reverse_proxy ${bindAddress}:${toString rocketPort}
      '';
    };
  };

  networking.firewall = {
    enable = true;
    allowedTCPPorts = [443];
  };
}
