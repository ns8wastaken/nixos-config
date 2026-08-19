{
  username,
  lib,
  ...
}: {
  system = {pkgs, ...}: {
    users.users.${username} = {
      isNormalUser = true;

      extraGroups = [
        "wheel"
        "video"
        "audio"
        "networkmanager"
      ];

      shell = pkgs.fish;
    };

    programs.fish.enable = true;
  };

  hjem = {pkgs, ...}: let
    findFiles = import ../../lib/find-files.nix {inherit lib;};
  in {
    clobberFiles = true;

    files = findFiles ./dotfiles;

    packages =
      (import ./pkgs pkgs)
      ++ [
        # pkgs.quickshell
        pkgs.bibata-cursors
      ];
  };
}
