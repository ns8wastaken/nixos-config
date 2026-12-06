{
  pkgs,
  confName,
}:
pkgs.writeText confName ''
  if status is-interactive
  end

  function bell_on_error --on-event fish_postexec
    test $status -ne 0; and printf '\a'
  end

  set -g fish_greeting '''

  set -gx EDITOR nvim
  set -gx VISUAL nvim

  abbr -a ls eza
  abbr -a la eza -a
  abbr -a ll eza -la --icons always
  abbr -a lt eza -aTF --git-ignore --group-directories-first

  ${pkgs.starship}/bin/starship init fish | source
''
