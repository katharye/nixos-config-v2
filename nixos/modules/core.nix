{ mkGroup, pkgsSet, ... }:
let
  p = pkgsSet.stable;
in
{
  imports = [
    (mkGroup {
      path = "mySystem.core";
      description = "Enable base utils";
      default = true;
      items = {
        utils.packages = with p; [
          bat vim tree
          curl wget git
          btop
          nix-init
          unzip zip
          ntfs3g
          home-manager
        ];

        zram.config.zramSwap = {
          enable = true;
          algorithm = "zstd";
          memoryPercent = 30;
        };
      };
    })
  ];
}