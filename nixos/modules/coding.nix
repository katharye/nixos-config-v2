{ config, lib, pkgsSet, ... }: 
let 
  inherit (lib) mkOption mkIf;
in
{
  options.mySystem.codingStuff.enable = mkOption {
    type = lib.types.bool;
    default = false;
    description = "Setting up software for programming";
  };

  config = mkIf config.mySystem.codingStuff.enable {
    environment.systemPackages = with pkgsSet.unstable; [
      clang-tools
      gcc
      gnumake
      python3
      pkg-config
      binutils
      typst
      lazygit
      # vscode
    ];
    programs.direnv = {
      enable = true;
      nix-direnv.enable = true; 
    };
  };
}