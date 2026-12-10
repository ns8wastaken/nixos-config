{
  username,
  myLib,
  ...
}: {
  system = {pkgs, ...}: {
    users.users.${username} = {
      isNormalUser = true;

      extraGroups = [
        "wheel"
        "input"
        "ydotool"
        "video"
        "audio"
        "networkmanager"
      ];

      shell = pkgs.fish;
    };
  };

  hjem = {pkgs, ...}: {
    clobberFiles = true;

    files = myLib.findDotfiles pkgs ./dotfiles;

    packages = import ./pkgs pkgs;
  };
}
