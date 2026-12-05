{ inputs, ... }:
{
  imports = [
    inputs.dms.homeModules.dank-material-shell
    inputs.dms.homeModules.niri
  ];

  programs.dank-material-shell = {
    enable = true;
    systemd.enable = true;            # автозапуск, niri.enableSpawn не включать вместе с ним

    enableSystemMonitoring = true;
    enableVPN = true;
    enableDynamicTheming = true;
    enableAudioWavelength = true;
    enableCalendarEvents = true;

    niri = {
      enableKeybinds = false;         # бинды в твоём binds.kdl
      enableSpawn = false;
      includes.enable = false;        # твой config.kdl сам подключает файлы dms/
    };

    # весь дамп настроек одним файлом; session намеренно не задаём,
    # поэтому обои, светлая/тёмная тема и ночной режим остаются изменяемыми
    settings = builtins.fromJSON (builtins.readFile ./dms/settings.json);
  };

  xdg.configFile."niri/config.kdl".source = ./niri/config.kdl;
  xdg.configFile."niri/dms/binds.kdl".source = ./niri/binds.kdl;
}