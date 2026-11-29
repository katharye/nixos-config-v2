{ hostname, hostStateVersion, username, pkgsSet, ... }:
{
  time.timeZone = "Europe/Moscow";
  networking.hostName = hostname;
  system.stateVersion = hostStateVersion;

  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  # чтобы пакеты и allowUnfree были теми же, что в pkgsSet
  nixpkgs.pkgs = pkgsSet.stable;

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  users.users.${username} = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" ];
  };
}