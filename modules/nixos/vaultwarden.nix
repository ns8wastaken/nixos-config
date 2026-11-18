{hostName, ...}: let
  tailnetName = "beagle-rainbow.ts.net";
  hostDomain = "${hostName}.${tailnetName}";

  bindAddress = "127.0.0.1";
  rocketPort = 8222;
  tailscalePort = 41641;
in {
  # networking.hosts = {
  #   "${bindAddress}" = [hostDomain];
  # };

  services.tailscale = {
    enable = true;
    port = tailscalePort;
    permitCertUid = "caddy";
  };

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
    allowedUDPPorts = [tailscalePort];
    allowedTCPPorts = [443];
  };
}
