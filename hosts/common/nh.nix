{config, ...}: {
  programs.nh = {
    enable = true;
    flake = "/home/ns8/nixos-config/";
    clean = {
      enable = true;
      extraArgs = "--keep-since 4d --keep 5";
    };
  };
}
