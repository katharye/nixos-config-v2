{ ... }:
{
  mySystem = {
    learnPackage.enable = true;
    internetPackage.enable = true;
    creativePackage.enable = false;
    universityPackage.enable = true;

    bootloader.limine.enable = true;
    bluetooth.enable = true;

    codingStuff.enable = true;
  
    desktop.enable = true;
    devopsUtils.enable = true;
    drivers = {
      amdDrivers.enable = true;
      common.enable     = true;
    };
    fonts.enable = true;
    flatpak.enable = true;

    gaming = {
      enable = true;
      eac.enable = false;
      sunshine.enable = false;
      vencord.enable = false;
    };

    LARP = true;

    maintenance.enable = true;
    network.vpn.enable = false;
    power.enable = true;

    vm.qemu.enable = true;
  };
}
