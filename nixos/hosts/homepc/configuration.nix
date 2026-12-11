{ ... }:
{
  mySystem = {
    learnPackage.enable      = true;
    internetPackage.enable   = true;
    creativePackage.enable   = true;
    universityPackage.enable = true;

    defaultPackage.obsidian.enable = false;

    bootloader.systemdBoot.enable = true;
    bluetooth.enable = false;

    codingStuff.enable = true;
  
    desktop.enable = true;
    devopsUtils.enable = true;
    drivers = {
      amdDrivers.enable  = true;
      gpuSettings.enable = true;
      common.enable      = true;
    };
    fonts.enable = true;
    flatpak.enable = true;

    gaming = {
      enable           = true;
      xpadneo.enable   = false;
      vencord.enable   = false;
      moonlight.enable = false;

      eac.enable       = false; # false for first start
    };

    LARP = true;

    maintenance = {
      enable = true;
      autoUpgrade.enable = false;
    };
    network.vpn.enable = false;

    vm.qemu.enable = true;
  };
}
