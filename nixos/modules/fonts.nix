{ config, lib, pkgs, ... }:
{
  options.mySystem.fonts.enable = lib.mkEnableOption "fonts (Latin, CJK, emoji, proprietary)";

  config = lib.mkIf config.mySystem.fonts.enable {
    fonts.packages = with pkgs; [
      jetbrains-mono
      inter
      noto-fonts
      noto-fonts-cjk-sans
      noto-fonts-cjk-serif
      noto-fonts-color-emoji
      font-awesome
      powerline-fonts
      powerline-symbols
      nerd-fonts.symbols-only
      corefonts
      vista-fonts
      google-fonts
      # шрифты DMS
      #(google-fonts.override { fonts = [ "GoogleSansFlex" "GochiHand" ]; })
    ];
  };
}