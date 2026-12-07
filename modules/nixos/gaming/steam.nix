{pkgs, ...}: {
  # Enable Steam system-wide (Configures Firewall rules & 32-bit drivers)
  programs.steam = {
    enable = true;

    # Open firewall ports for Steam Remote Play
    remotePlay.openFirewall = true;

    # Open firewall ports for Source Dedicated Server / multiplayer hosting
    dedicatedServer.openFirewall = true;

    # Open firewall ports for Steam Local Network Game Transfers
    localNetworkGameTransfers.openFirewall = true;

    # Enable GameMode integration directly inside Steam
    gamescopeSession.enable = true;
  };

  # Performance utilities (GameMode & MangoHud)
  programs.gamemode.enable = true;

  # Hardware support for controllers & VR
  hardware = {
    # System udev rules for different hardware
    steam-hardware.enable = true;

    # 32-bit Graphics driver support (crucial for proton/wine)
    graphics.enable32Bit = true;
  };

  # Essential gaming tools
  environment.systemPackages = with pkgs; [
    mangohud # On-screen performance overlay (FPS, Temps, CPU/GPU usage)
    protonup-qt # GUI tool to easily install & manage Proton-GE versions
    gamescope # SteamOS micro-compositor for resolution scaling / HDR
  ];
}
