{ config, lib, pkgs, username, ... }:
{
  programs.zsh.enable = true;
  users = {
    defaultUserShell = pkgs.zsh;

    users."${username}" = {
      initialPassword = "changeme"; # Обязательно сменить пароль passwd
      isNormalUser = true;
      extraGroups = [ 
        "wheel" "video" 
      ];
    };
  };
}
