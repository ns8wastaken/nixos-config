lib: pkgs: let
  inherit (builtins) toString pathExists unsafeDiscardStringContext;
  inherit (lib.attrsets) listToAttrs;
  inherit (lib.filesystem) listFilesRecursive;
  inherit (lib.lists) map;
  inherit (lib.strings) removePrefix removeSuffix;

  findDynamicFiles = directory: let
    directoryPrefix = (toString directory) + "/";
  in
    if pathExists directory
    then
      listToAttrs
      (map
        (filepath: let
          relPath = removePrefix directoryPrefix (toString filepath);
          cleanPath = removeSuffix ".nix" relPath;
        in {
          name = unsafeDiscardStringContext cleanPath;
          value.source = import filepath {inherit pkgs;};
        })
        (listFilesRecursive directory))
    else {};
in
  findDynamicFiles
