{ config, lib, inputs, ... }:
{
  imports = [ inputs.nix-flatpak.nixosModules.nix-flatpak ];

  options.mySystem.flatpak.enable = lib.mkEnableOption "Flatpak with Flathub";

  config = lib.mkIf config.mySystem.flatpak.enable { services.flatpak.enable = true; }; 
  # to install flatpak packages type services.flatpak.packages = [ ... ];
}