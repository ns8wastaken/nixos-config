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
    findFilesSmart = import ../../lib/find-dotfiles-smart.nix lib pkgs;
  in {
    clobberFiles = true;

    files = findFilesSmart ./dotfiles;

    packages =
      (import ./pkgs pkgs)
      ++ [
        # pkgs.quickshell
        pkgs.bibata-cursors
      ];
  };
}
