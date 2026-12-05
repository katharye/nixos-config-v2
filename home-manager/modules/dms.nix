{ config, inputs, ... }:
let
  repo = "${config.home.homeDirectory}/nix/home-manager/profiles/katharye";
  link = path: config.lib.file.mkOutOfStoreSymlink "${repo}/${path}";
in
{
  imports = [
    inputs.dms.homeModules.dank-material-shell
  ];

  programs.dank-material-shell = {
    enable = true;
    systemd.enable = true;

    enableSystemMonitoring = true;
    enableVPN = true;
    enableDynamicTheming = true;
    enableAudioWavelength = true;
    enableCalendarEvents = true;
  };

  xdg.configFile = {
    "dms/settings.json".source = link "dms/settings.json";
    "niri/config.kdl".source = link "niri/config.kdl";
    "niri/dms/binds.kdl".source = link "niri/binds.kdl";
  };
}