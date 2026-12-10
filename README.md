# nixos-config

My NixOS config: a flake with [hjem](https://github.com/feel-co/hjem) for dotfiles.

## Layout

```
flake.nix                 inputs, hosts, formatter, checks
lib/
  hosts-builder.nix       one nixosConfiguration per directory in hosts/
  users-builder.nix       loads every users/<name>/ and hands it `myLib`
  find-dotfiles-smart.nix turns a dotfiles/ tree into hjem `files`
hosts/
  common/                 shared by every host (imports all of modules/nixos)
  <hostname>/             default.nix + hardware-configuration.nix; the folder name sets the hostname
modules/nixos/<area>/     system modules; machine-specific ones sit behind `my.*.enable`
overlays/                 exposes flake-input packages as pkgs.*
users/<name>/
  default.nix             returns { system = <NixOS module>; hjem = <hjem module>; }
  pkgs/                   per-user package lists
  dotfiles/               mirrored into $HOME
```

## Dotfiles

Each file under `users/<name>/dotfiles/` is linked to the same path under `$HOME`.

- `foo.nixified.nix` is deployed as `foo`. It is called with `{pkgs, confName}` and has to return a path or derivation, e.g. `pkgs.writeText confName ''...''`. Use it when a config needs store paths or Nix values.
- Repo metadata (`.gitignore`, `.luarc.json`) is skipped. See `ignoredNames` in `lib/find-dotfiles-smart.nix`.
- Files are copied into the store, so edits take effect after a rebuild.

## Module flags

Generic modules (core, desktop) are always on. Hardware- or role-specific modules are turned on per host:

```nix
my.hardware.nvidia.enable = true;           # plus hardware.nvidia.prime bus IDs
my.hardware.intelGpu.enable = true;
my.hardware.cachyosPerformance.enable = true;
my.gaming.enable = true;
my.services.tailscale.enable = true;
my.services.vaultwarden.enable = true;      # requires tailscale
```

## Adding things

- **Host**: create `hosts/<name>/` with `default.nix` (set `my.*` flags and `system.stateVersion`) and the generated `hardware-configuration.nix`. Run `git add` on them, because flakes only see tracked files.
- **User**: create `users/<name>/default.nix` returning `{ system, hjem }`. It is applied to every host.

## Commands

```sh
nh os switch .          # build + activate
nix fmt .               # alejandra
nix flake check         # statix, deadnix, and build every host
```
