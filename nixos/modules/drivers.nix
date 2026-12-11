{ config, mkGroup, pkgsSet, username, lib, ... }:
let
  p = pkgsSet.stable;
  u = pkgsSet.unstable;
  
  repo = "/home/${username}/nix/home-manager/profiles/katharye";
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

        gpuSettings.config = {
          services.lact = {
            enable = true;
            package = u.lact;
          };
          hardware.amdgpu.overdrive.enable = true;

          environment.etc."lact/config.yaml".source = lib.mkForce "${repo}/lact/config.yaml";
        };
        common.config = {
          hardware.enableRedistributableFirmware = true;
          hardware.graphics.enable = true;
        };
      };
    })
  ];
}