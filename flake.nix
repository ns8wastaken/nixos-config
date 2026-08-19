{
  description = "My NixOS config";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    chaotic.url = "github:chaotic-cx/nyx/nyxpkgs-unstable";

    hjem = {
      url = "github:feel-co/hjem";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # hjem-impure = {
    #   url = "github:Rexcrazy804/hjem-impure";
    # };

    # quickshell = {
    #   url = "git+https://git.outfoxxed.me/outfoxxed/quickshell";
    #   inputs.nixpkgs.follows = "nixpkgs";
    # };

    zen-browser = {
      url = "github:youwen5/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = {
    self,
    nixpkgs,
    ...
  } @ inputs: let
    hostsBuilder = import ./lib/hosts-builder.nix {
      inherit (nixpkgs) lib;
      inherit inputs;
    };

    hostBuild = hostsBuilder.mkHosts {
      hostsPath = ./hosts;
      usersPath = ./users;
    };
  in {
    # Auto-generated host machines
    nixosConfigurations = hostBuild.nixosConfigurations;

    # Automatically creates a formatter package for every architecture present in hosts/
    formatter = nixpkgs.lib.genAttrs hostBuild.systems (
      system:
        nixpkgs.legacyPackages.${system}.alejandra
    );
  };
}
