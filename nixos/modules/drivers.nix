{ config, mkGroup, pkgsSet, ... }:
let
  p = pkgsSet.stable;
in
{
  imports = [
    (mkGroup {
      path = "mySystem.drivers";
      description = "GPU drivers";
      default = false;
      items = {
        intelDrivers.config = {
          hardware.graphics = {
            enable = true;
            enable32Bit = true;
            extraPackages = with p; [ intel-media-driver ];
          };
        };

        amdDrivers.config = {
          hardware.graphics = {
            enable = true;
            enable32Bit = true;
          };
        };

        nvidiaDrivers.config = {
          services.xserver.videoDrivers = [ "nvidia" ];   # так грузится драйвер, и без X-сервера
          hardware.graphics.enable = true;                # библиотеки для NVENC/CUDA
          hardware.nvidia = {
            open = false;
            package = config.boot.kernelPackages.nvidiaPackages.legacy_580;
          };
        };
      };
    })
  ];
}