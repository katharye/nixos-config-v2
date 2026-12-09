{ config, mkGroup, ... }:

{
  imports = [
    (mkGroup {
      path = "mySystem.bootloader";
      description = "Bootloader (enable exactly one item, not the group)";
      default = false;
      items = {
        limine = {
          description = "Limine bootloader";
          config = {
            assertions = [{
              assertion = !config.mySystem.bootloader.systemdBoot.enable;
              message = "mySystem.bootloader: enable either limine or systemdBoot, not both.";
            }];

            boot.loader = {
              efi.canTouchEfiVariables = true;
              systemd-boot.enable = false;

              limine = {
                enable = true;
                efiSupport = true;
                maxGenerations = 20;

                style = {
                  graphicalTerminal = { # Rosé Pine Moon
                    palette          = "232136;eb6f92;9ccfd8;f6c177;3e8fb0;c4a7e7;9ccfd8;e0def4";
                    brightPalette    = "6e6a86;eb6f92;9ccfd8;f6c177;3e8fb0;c4a7e7;9ccfd8;e0def4";

                    background       = "232136";
                    foreground       = "e0def4";

                    brightBackground = "6e6a86";
                    brightForeground = "e0def4";
                  };

                  wallpapers = [ ];
                  backdrop = "232136";
                };
              };
            };
          };
        };

        systemdBoot = {
          description = "systemd-boot bootloader";
          config = {
            assertions = [{
              assertion = !config.mySystem.bootloader.limine.enable;
              message = "mySystem.bootloader: enable either limine or systemdBoot, not both.";
            }];

            boot.loader = {
              efi.canTouchEfiVariables = true;
              systemd-boot = {
                enable = true;
                configurationLimit = 20;
                editor = false;  # запрет правки параметров ядра из меню
              };
            };
          };
        };
      };
    })
  ];
}