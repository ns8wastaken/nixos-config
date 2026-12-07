{...}: {
  programs.fish = {
    enable = true;
    useBabelfish = true;
  };

  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
  };
}
