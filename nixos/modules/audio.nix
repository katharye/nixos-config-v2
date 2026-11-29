{ config, lib, pkgs, ... }: 
let 
  inherit (lib) mkOption mkIf;
in
{
  options.mySystem.audio.enable = mkOption {
    type = lib.types.bool;
    default = true;
    description = "Setting up audio layer (PipeWire) and control utilities";
  };
  config = mkIf config.mySystem.audio.enable {
    security.rtkit.enable = true;

    services.pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
    };
    environment.systemPackages = [ pkgs.pwvucontrol ];
  };
}
