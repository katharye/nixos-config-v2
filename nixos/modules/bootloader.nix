{ ... }:

{
  boot.loader = {
    systemd-boot.enable = false;
    efi.canTouchEfiVariables = true;

    limine = {
      enable = true;
      efiSupport = true;
      maxGenerations = 20;

      style = {
        graphicalTerminal = { # Rosé Pine Moon
          palette          = "232136;eb6f92;9ccfd8;f6c177;3e8fb0;c4a7e7;9ccfd8;e0def4";
          brightPalette    = "6e6a86;eb6f92;9ccfd8;f6c177;3e8fb0;c4a7e7;9ccfd8;e0def4";

          background       = "232136";
          foreground       = "e0def4";

          brightBackground = "6e6a86";
          brightForeground = "e0def4";
        };
        
        wallpapers = [ ];
        backdrop = "232136";
      };
    };
  };
}
