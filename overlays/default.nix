# Expose packages from flake inputs under pkgs.*
inputs: final: _prev: let
  system = final.stdenv.hostPlatform.system;
in {
  zen-browser = inputs.zen-browser.packages.${system}.default;
  my-nvim-config = inputs.my-nvim-config.packages.${system}.default;
  spicetify = inputs.spicetify-nix.legacyPackages.${system};
  inherit (inputs.github-copilot-nix.packages.${system}) github-copilot-desktop github-copilot-cli;
}
