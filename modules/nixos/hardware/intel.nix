# Intel iGPU video acceleration (VA-API)
{
  config,
  lib,
  pkgs,
  ...
}: {
  options.my.hardware.intelGpu.enable = lib.mkEnableOption "Intel iGPU hardware video acceleration";

  config = lib.mkIf config.my.hardware.intelGpu.enable {
    hardware.graphics = {
      enable = true;
      extraPackages = [pkgs.intel-media-driver];
    };
  };
}
