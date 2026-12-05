# home-manager/profiles/katharye/home.nix
{ username, homeStateVersion, ... }:
{
  home = {
    inherit username;
    homeDirectory = "/home/${username}";
    stateVersion = homeStateVersion;
  };

  programs.home-manager.enable = true;

  xdg.configFile."niri/config.kdl".source = ./niri/config.kdl;
  xdg.configFile."niri/dms/binds.kdl".source = ./niri/binds.kdl;
}