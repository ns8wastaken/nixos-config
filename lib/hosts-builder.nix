{
  lib,
  inputs,
}: let
  usersBuilder = import ./users-builder.nix {inherit lib;};

  overlay = import ../overlays inputs;

  mkHosts = {
    hostsPath,
    usersPath,
    sharedModules ? [],
  }: let
    users = usersBuilder.getUsers usersPath;
    hostNames = builtins.filter (name: name != "common") (usersBuilder.getDirNames hostsPath);

    commonPath = hostsPath + "/common";
    hasCommon = builtins.pathExists (commonPath + "/default.nix");

    # The system architecture comes from nixpkgs.hostPlatform (set in hardware-configuration.nix)
    buildHost = hostName: let
      hostPath = hostsPath + "/${hostName}";
      hardwareConfigPath = hostPath + "/hardware-configuration.nix";
    in
      lib.nixosSystem {
        specialArgs = {inherit inputs;};
        modules =
          [
            {
              nixpkgs = {
                overlays = [overlay];
                config.allowUnfree = true;
              };
            }
          ]
          ++ (lib.optional hasCommon commonPath)
          ++ (lib.optional (builtins.pathExists hardwareConfigPath) hardwareConfigPath)
          ++ users.systemModules
          ++ sharedModules
          ++ [
            {hjem.users = users.hjemAttrSet;}
            {networking.hostName = lib.mkDefault hostName;} # Auto-sets hostname from folder name
            hostPath
          ];
      };

    nixosConfigurations = lib.genAttrs hostNames buildHost;

    # Unique system architectures across all hosts
    systems = lib.unique (
      lib.mapAttrsToList (_: host: host.config.nixpkgs.hostPlatform.system) nixosConfigurations
    );
  in {
    inherit nixosConfigurations systems;
  };
in {
  inherit mkHosts;
}
