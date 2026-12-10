{
  description = "My NixOS config";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    chaotic.url = "github:chaotic-cx/nyx/nyxpkgs-unstable";

    hjem = {
      url = "github:feel-co/hjem";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # quickshell = {
    #   url = "git+https://git.outfoxxed.me/outfoxxed/quickshell";
    #   inputs.nixpkgs.follows = "nixpkgs";
    # };

    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    spicetify-nix = {
      url = "github:Gerg-L/spicetify-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    my-nvim-config = {
      url = "github:ns8wastaken/nvim-config";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    github-copilot-nix = {
      url = "github:fumoctl/GithubCopilot-Nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-flatpak.url = "github:gmodena/nix-flatpak/?ref=latest";
  };

  outputs = {nixpkgs, ...} @ inputs: let
    hostsBuilder = import ./lib/hosts-builder.nix {
      inherit (nixpkgs) lib;
      inherit inputs;
    };

    hostBuild = hostsBuilder.mkHosts {
      hostsPath = ./hosts;
      usersPath = ./users;

      # NixOS modules from flake inputs, applied to every host
      sharedModules = [
        inputs.chaotic.nixosModules.default
        inputs.spicetify-nix.nixosModules.default
        inputs.nix-flatpak.nixosModules.nix-flatpak
        inputs.hjem.nixosModules.default
      ];
    };
  in {
    # Auto-generated host machines
    inherit (hostBuild) nixosConfigurations;

    # Automatically creates a formatter package for every architecture present in hosts/
    formatter = nixpkgs.lib.genAttrs hostBuild.systems (
      system:
        nixpkgs.legacyPackages.${system}.alejandra
    );

    # `nix flake check`: lint + dead-code scan, and build every host
    checks = nixpkgs.lib.genAttrs hostBuild.systems (
      system: let
        pkgs = nixpkgs.legacyPackages.${system};
        lint = name: cmd:
          pkgs.runCommand name {} ''
            cd ${./.}
            ${cmd}
            touch $out
          '';
        hostsForSystem =
          nixpkgs.lib.filterAttrs
          (_: host: host.config.nixpkgs.hostPlatform.system == system)
          hostBuild.nixosConfigurations;
      in
        {
          statix = lint "statix" "${pkgs.statix}/bin/statix check .";
          deadnix = lint "deadnix" "${pkgs.deadnix}/bin/deadnix --fail --exclude hosts/*/hardware-configuration.nix -- .";
        }
        // nixpkgs.lib.mapAttrs' (name: host: {
          name = "host-${name}";
          value = host.config.system.build.toplevel;
        })
        hostsForSystem
    );
  };
}
