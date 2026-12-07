{...}: {
  # Needed for audio consistency (gives higher cpu priority to audio threads)
  security.rtkit.enable = true;

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true; # Required for 32-bit Steam games / Wine
    pulse.enable = true;
  };
}
