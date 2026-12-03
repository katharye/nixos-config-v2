{ hostname, hostStateVersion, username, pkgsSet, ... }:
{
  time.timeZone = "Europe/Moscow";
  i18n.defaultLocale = "en_US.UTF-8";

  networking.hostName = hostname;
  system.stateVersion = hostStateVersion;

  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  # чтобы пакеты и allowUnfree были теми же, что в pkgsSet
  nixpkgs.pkgs = pkgsSet.stable;
}