{
  inputs,
  lib,
  ...
}: let
  dirContents = builtins.readDir ./.;
  overlayFiles = builtins.filter (
    name: name != "default.nix" && (lib.hasSuffix ".nix" name)
  ) (builtins.attrNames dirContents);
in
  map (file: import (./. + "/${file}") inputs) overlayFiles
