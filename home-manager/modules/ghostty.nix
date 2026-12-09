# home-manager/profiles/katharye/ghostty.nix
{ pkgsSet, ... }:
{
  programs.ghostty = {
    enable = true;
    # package = pkgsSet.unstable.ghostty;   # если нужна свежая версия вместо stable

    settings = {
      font-size = 12;

      window-decoration = false;
      window-padding-x = 12;
      window-padding-y = 12;
      background-opacity = 1.0;
      # background-blur-radius = 32;        # см. замечание ниже

      cursor-style = "block";
      cursor-style-blink = true;

      scrollback-limit = 10000000;          # в байтах
      mouse-hide-while-typing = true;
      copy-on-select = false;
      confirm-close-surface = false;
      app-notifications = false;

      unfocused-split-opacity = 0.7;
      unfocused-split-fill = "#44464f";

      gtk-titlebar = false;
      gtk-single-instance = true;

      shell-integration = "detect";
      shell-integration-features = "cursor,sudo,title";

      keybind = [
        "ctrl+key_t=new_tab"
        "ctrl+shift+key_c=copy_to_clipboard"
        "ctrl+shift+key_v=paste_from_clipboard"
        "ctrl+shift+key_w=close_surface"
        "ctrl+shift+key_n=new_window"
        "ctrl+plus=increase_font_size:1"
        "ctrl+minus=decrease_font_size:1"
        "ctrl+zero=reset_font_size"
        "shift+enter=text:\\n"
      ];

      theme = "dankcolors";
    };
  };
}