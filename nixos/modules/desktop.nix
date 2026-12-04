{ mkGroup, pkgsSet, ... }:
let
  p = pkgsSet.stable;
in
{
  imports = [
    (mkGroup {
      path = "mySystem.desktop";
      description = "Enable desktop";
      default = false;
      items = {
        dmsShell.config = {
          programs.dms-shell = {
            enable = true;
            systemd.enable = true;

            enableSystemMonitoring = true;     # System monitoring widgets
            enableVPN = true;                  # VPN management widget
            enableDynamicTheming = true;       # Wallpaper-based theming (matugen)
            enableAudioWavelength = true;      # Audio visualizer (cava)
            enableCalendarEvents = true;       # Calendar integration (khal)
          
            plugins = { };
          };
        };

        niri.config = { programs.niri.enable = true; };
        
        waylandUtils.packages = [ p.xwayland-satellite ];

        greeter.config = {
          services.displayManager.dms-greeter = {
            enable = true;
            compositor.name = "niri";
          };
        };
        printing.config = {
          services.printing.enable = true;
          environment.systemPackages = [ pkgsSet.stable.cups-pk-helper ];
          services.dbus.packages = [ pkgsSet.stable.cups-pk-helper ];
        };
      };
    })
  ];
}
