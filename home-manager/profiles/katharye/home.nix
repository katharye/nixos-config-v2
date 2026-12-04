# home-manager/profiles/katharye/home.nix
{ username, homeStateVersion, ... }:
{
  home = {
    inherit username;
    homeDirectory = "/home/${username}";
    stateVersion = homeStateVersion;
  };

  programs.home-manager.enable = true;
}