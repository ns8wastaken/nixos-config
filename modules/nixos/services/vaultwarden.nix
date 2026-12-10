# Vaultwarden served over Tailscale (see ./tailscale.nix) via Caddy
{
  config,
  lib,
  ...
}: let
  hostDomain = "${config.networking.hostName}.${config.my.services.tailscale.tailnetName}";

  bindAddress = "127.0.0.1";
  rocketPort = 8222;
in {
  options.my.services.vaultwarden.enable = lib.mkEnableOption "Vaultwarden behind Caddy on the tailnet";

  config = lib.mkIf config.my.services.vaultwarden.enable {
    assertions = [
      {
        assertion = config.my.services.tailscale.enable;
        message = "my.services.vaultwarden requires my.services.tailscale (Caddy gets its TLS cert from Tailscale).";
      }
    ];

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
  };
}
