inputs: final: prev: {
  spicetify = inputs.spicetify-nix.legacyPackages.${final.stdenv.hostPlatform.system};
}
