lib: pkgs: let
  inherit (builtins) baseNameOf toString pathExists unsafeDiscardStringContext;
  inherit (lib.attrsets) listToAttrs;
  inherit (lib.filesystem) listFilesRecursive;
  inherit (lib.lists) map filter elem;
  inherit (lib.strings) hasSuffix removePrefix removeSuffix;

  nixifiedSuffix = ".nixified.nix";

  # Repo/editor metadata that lives next to dotfiles but must not be deployed to $HOME
  ignoredNames = [".gitignore" ".luarc.json"];
  isDeployable = filepath: !(elem (baseNameOf (toString filepath)) ignoredNames);

  findFiles = directory: let
    directoryPrefix = (toString directory) + "/";
  in
    if pathExists directory
    then
      listToAttrs
      (map
        (filepath: let
          pathStr = toString filepath; # /path/to/nixos-config/path/to/thing
          relPath = removePrefix directoryPrefix pathStr; # nixos-config/path/to/thing
          isNixifiedNix = hasSuffix nixifiedSuffix pathStr; # ends with .nixified.nix?

          # nixos-config/path/to/thing with [.nixified.nix] removed
          name = unsafeDiscardStringContext (
            if isNixifiedNix
            then removeSuffix nixifiedSuffix relPath
            else relPath
          );

          # thing (with [.nixified.nix] removed)
          confName = baseNameOf name;

          source =
            if isNixifiedNix
            then import filepath {inherit pkgs confName;}
            else filepath;
        in {
          inherit name;
          value.source = source;
        })
        (filter isDeployable (listFilesRecursive directory)))
    else {};
in
  findFiles
