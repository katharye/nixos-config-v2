{ ... }:
{
  mySystem = {
    learnPackage.enable = true;
    bluetooth.enable = true;

    codingStuff = {
      enable = true;
      vscode.enable = false;   # включить после первой загрузки
    };
    desktop.enable = true;
    devopsUtils.enable = true;
    drivers.amdDrivers.enable = true;
    fonts.enable = true;
    flatpak.enable = true;

    gaming = {
      enable = true;
      sunshine.enable = false;
      vencord.enable = false;
    };

    LARP = true;
    network.vpn.enable = false;
    power.enable = true;

    vm.qemu.enable = true;
  };
}
