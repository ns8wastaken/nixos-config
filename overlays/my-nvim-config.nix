inputs: final: prev: {
  my-nvim-config = inputs.my-nvim-config.packages.${final.stdenv.hostPlatform.system}.default;
}
