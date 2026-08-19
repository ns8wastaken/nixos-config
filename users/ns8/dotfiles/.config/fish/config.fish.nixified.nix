{
  pkgs,
  confName,
}:
pkgs.writeText confName ''
  if status is-interactive
  end

  set -g fish_greeting '''

  set -gx EDITOR ${pkgs.neovim}/bin/nvim
  set -gx VISUAL ${pkgs.neovim}/bin/nvim

  abbr -a ls ${pkgs.eza}/bin/eza
  abbr -a la ${pkgs.eza}/bin/eza -a
  abbr -a ll ${pkgs.eza}/bin/eza -la --icons always
  abbr -a lt ${pkgs.eza}/bin/eza -aT --git-ignore

  ${pkgs.starship}/bin/starship init fish | source
''
