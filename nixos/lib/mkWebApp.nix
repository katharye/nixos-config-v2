{ pkgs, lib, ... }:
{ name, url, icon }:
let
  iconFile = pkgs.fetchurl {
    name = "${icon.domain}-icon.png"; # без name из-за ?query будет кривое имя в сторе
    url = "https://www.google.com/s2/favicons?domain=${icon.domain}&sz=128";
    sha256 = icon.hash or lib.fakeHash; # если хеш не указан, Nix сам покажет правильный
  };
in
{
  inherit name;
  icon = iconFile;
  exec = "${pkgs.chromium}/bin/chromium --app=${url}";
  terminal = false;
  categories = [ "Network" "WebBrowser" ];
}