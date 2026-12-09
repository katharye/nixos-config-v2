{ pkgs, lib, ... }:
{ name, url, icon }:
let
  iconFile = pkgs.fetchurl {
    name = "${icon.domain}-icon.png";
    url = "https://www.google.com/s2/favicons?domain=${icon.domain}&sz=${toString size}";
    sha256 = icon.hash or lib.fakeHash;
  };
  size = 128;
  r = size / 2;  # радиус = 64

  roundIcon = src: pkgs.runCommand "${icon.domain}-round.png"
    { nativeBuildInputs = [ pkgs.imagemagick ]; }
    ''
      magick ${src} -background none -resize ${toString size}x${toString size} \
        -gravity center -extent ${toString size}x${toString size} \
        \( -size ${toString size}x${toString size} xc:none -fill white \
           -draw "circle ${toString r},${toString r} ${toString r},0" \) \
        -compose DstIn -composite $out
    '';
in
{
  inherit name;
  icon = roundIcon iconFile;
  exec = "${pkgs.chromium}/bin/chromium --app=${url}";
  terminal = false;
  categories = [ "Network" "WebBrowser" ];
}