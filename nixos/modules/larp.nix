{ config, lib, pkgsSet, ... }:
{
  options.mySystem.LARP = lib.mkEnableOption "terminal toys (larp award)";

  config = lib.mkIf config.mySystem.LARP {
    environment.systemPackages = with pkgsSet.unstable; [
      asciiquarium cava cmatrix peaclock pipes-rs
      nudoku bastet cbonsai mapscii fastfetch
    ];
  };
}