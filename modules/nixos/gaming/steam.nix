# Steam, GameMode and gaming tools
{
  config,
  lib,
  pkgs,
  ...
}: {
  options.my.gaming.enable = lib.mkEnableOption "Steam and gaming tools";

  config = lib.mkIf config.my.gaming.enable {
    # programs.steam also enables hardware.graphics.enable32Bit for Proton/Wine
    programs.steam = {
      enable = true;

      # Open firewall ports for Steam Remote Play
      remotePlay.openFirewall = true;

      # Open firewall ports for Source Dedicated Server / multiplayer hosting
      dedicatedServer.openFirewall = true;

      # Open firewall ports for Steam Local Network Game Transfers
      localNetworkGameTransfers.openFirewall = true;

      # Gamescope session entry in the display manager
      gamescopeSession.enable = true;
    };

    # Performance utilities
    programs.gamemode.enable = true;

    # udev rules for Steam controllers & VR
    hardware.steam-hardware.enable = true;

    environment.systemPackages = with pkgs; [
      mangohud # On-screen performance overlay (FPS, Temps, CPU/GPU usage)
      protonup-qt # GUI tool to easily install & manage Proton-GE versions
      gamescope # SteamOS micro-compositor for resolution scaling / HDR
    ];
  };
}
