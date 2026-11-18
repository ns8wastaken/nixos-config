inputs: final: prev: {
  github-copilot-desktop = inputs.github-copilot-nix.packages.${final.stdenv.hostPlatform.system}.github-copilot-desktop;
  github-copilot-cli = inputs.github-copilot-nix.packages.${final.stdenv.hostPlatform.system}.github-copilot-cli;
}
