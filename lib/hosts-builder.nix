{
  lib,
  inputs,
}: let
  usersBuilder = import ./users-builder.nix {inherit lib;};

  overlays = import ../overlays {inherit lib inputs;};

  mkHosts = {
    hostsPath,
    usersPath,
    defaultSystem ? "x86_64-linux",
  }: let
    users = usersBuilder.getUsers usersPath;
    allDirs = usersBuilder.getDirNames hostsPath;
    hostNames = builtins.filter (name: name != "common") allDirs;

    commonPath = hostsPath + "/common";
    hasCommon = builtins.pathExists (commonPath + "/default.nix");

    # Helper to build a single NixOS configuration
    buildHost = hostName: let
      hostPath = hostsPath + "/${hostName}";

      # Check if hardware-configuration.nix exists in this host's folder
      hardwareConfigPath = hostPath + "/hardware-configuration.nix";
      hasHardwareConfig = builtins.pathExists hardwareConfigPath;

      # Allow host default.nix to override system (e.g. { system = "aarch64-linux"; ... })
      hostConfig = import hostPath;
      hostSystem =
        if builtins.isAttrs hostConfig && hostConfig ? system
        then hostConfig.system
        else defaultSystem;
    in {
      system = hostSystem;
      config = lib.nixosSystem {
        system = hostSystem;
        specialArgs = {inherit inputs hostName;};
        modules =
          [
            {
              nixpkgs = {
                inherit overlays;
                config.allowUnfree = true;
              };
            }
          ]
          ++ (lib.optional hasCommon commonPath)
          ++ (lib.optional hasHardwareConfig hardwareConfigPath)
          ++ users.systemModules
          ++ [
            inputs.chaotic.nixosModules.default
            inputs.spicetify-nix.nixosModules.default
            inputs.nix-flatpak.nixosModules.nix-flatpak

            inputs.hjem.nixosModules.default
            {hjem.users = users.hjemAttrSet;}

            {networking.hostName = lib.mkDefault hostName;} # Auto-sets hostname from folder name

            hostPath
          ];
      };
    };

    # Build all host data pairs: [ { name = "laptop"; value = { system = "..."; config = ...; }; } ... ]
    hostPairs =
      map (hostName: {
        name = hostName;
        value = buildHost hostName;
      })
      hostNames;

    # Map of hostname -> nixosSystem config
    nixosConfigurations = lib.listToAttrs (
      map (pair: {
        name = pair.name;
        value = pair.value.config;
      })
      hostPairs
    );

    # Extract unique system architectures across all discovered hosts
    discoveredSystems = lib.unique (map (pair: pair.value.system) hostPairs);
  in {
    inherit nixosConfigurations;
    systems = discoveredSystems;
  };
in {
  inherit mkHosts;
}
