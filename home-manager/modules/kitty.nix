{ ... }:

{
  programs.kitty = {
    enable = true;
    settings = {
      confirm_os_window_close = 0;

      scrollback_lines = 10000;
      wheel_scroll_multiplier = 5.0;
      window_margin_width = 5;
      
      enable_audio_bell = false;
      visual_bell_duration = "0.0";
    };
  };
}