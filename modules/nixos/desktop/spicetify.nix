{pkgs, ...}: {
  programs.spicetify = {
    enable = true;

    enabledExtensions = with pkgs.spicetify.extensions; [
      adblock
      hidePodcasts
      shuffle # shuffle+ (special characters are sanitized out of extension names)
    ];
    enabledCustomApps = with pkgs.spicetify.apps; [
      newReleases
      ncsVisualizer
    ];
    enabledSnippets = with pkgs.spicetify.snippets; [
      pointer
    ];

    # theme = pkgs.spicetify.themes.defaultDynamic;
    # theme = pkgs.spicetify.themes.hazy;
    theme = pkgs.spicetify.themes.text;
  };
}
