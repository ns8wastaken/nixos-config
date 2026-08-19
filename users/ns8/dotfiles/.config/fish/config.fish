if status is-interactive
end

set -g fish_greeting ''

set -gx EDITOR nvim
set -gx VISUAL nvim

abbr -a ls eza
abbr -a la eza -a
abbr -a ll eza -la --icons always

starship init fish | source
