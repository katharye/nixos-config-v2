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
        
        qt.config = {
          environment.systemPackages = with p; [
            kdePackages.qt6ct
            libsForQt5.qt5ct
          ];
          environment.sessionVariables.QT_QPA_PLATFORMTHEME = "qt6ct";
        };
      };
    })
  ];
}
