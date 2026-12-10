{lib}: let
  # Helpers handed to every users/<name>/default.nix
  myLib = {
    findDotfiles = import ./find-dotfiles-smart.nix lib;
  };

  getDirNames = path: lib.attrNames (lib.filterAttrs (_: type: type == "directory") (builtins.readDir path));

  # Read and aggregate all user configs from a directory
  getUsers = usersPath: let
    userNames = getDirNames usersPath;

    userConfigs =
      map (username: {
        inherit username;
        config = import (usersPath + "/${username}") {inherit username lib myLib;};
      })
      userNames;
  in {
    systemModules = map (u: u.config.system) userConfigs;
    hjemAttrSet = lib.listToAttrs (
      map (u: {
        name = u.username;
        value = u.config.hjem;
      })
      userConfigs
    );
  };
in {
  inherit getDirNames getUsers;
}
