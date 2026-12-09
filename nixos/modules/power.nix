{ mkGroup, ... }:

{
  imports = [
    (mkGroup {
      path = "mySystem.power";
      description = "Laptop power management";
      default = false;
      items = {
        # профили performance / balanced / power-saver
        profiles.config.services.power-profiles-daemon.enable = true;

        # данные о батарее для виджетов и уведомлений
        upower.config.services.upower.enable = true;

        # что делать при закрытии крышки
        lidActions.config.services.logind.settings.Login = {
          HandleLidSwitch = "suspend-then-hibernate";   # от батареи
          HandleLidSwitchExternalPower = "suspend";     # от сети
          HandleLidSwitchDocked = "ignore";             # с внешним монитором
        };

        # обработка нажатий кнопки включения
        powerKeyActions.config.services.logind.settings.Login = {
          PowerKey = "hibernate";                       # При нажатии гибернация
          PowerKeyLongPress = "poweroff";               # При зажатии выключение
        };
      };
    })
  ];
}