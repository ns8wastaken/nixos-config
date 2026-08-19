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
    findFiles = import ../../lib/find-files.nix lib;
    findNixifiedFiles = import ../../lib/find-nixified-files.nix lib pkgs;
  in {
    clobberFiles = true;

    files =
      (findFiles ./dotfiles)
      // (findNixifiedFiles ./nixified-dotfiles);
    # // {
    #   ".gitconfig".source = gitConfig;
    # };

    packages =
      (import ./pkgs pkgs)
      ++ [
        # pkgs.quickshell
        pkgs.bibata-cursors
      ];
  };
}
