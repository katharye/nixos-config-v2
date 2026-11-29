{ config, lib, pkgs, ... }: 
let 
  inherit (lib) mkOption mkIf;
in
{
  options.mySystem.bluetooth.enable = mkOption {
    type = lib.types.bool;
    default = false;
    description = "Setting up bluetooth and control utilities";
  };

  config = mkIf config.mySystem.bluetooth.enable {
    hardware.bluetooth = {
      enable = true;
      powerOnBoot = false;
      settings.General = {
        Enable = "Source,Sink,Media,Socket";
        Experimental = true;
      };
    };

    environment.systemPackages = [ pkgs.bluetui ];
  };
}  
