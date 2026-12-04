{ pkgsSet, mkGroup, ...}:
let
  p_u = pkgsSet.unstable;
in
{
  imports = [
    # GROUP 1 LEARN PACKAGE
    (mkGroup {
      path = "mySystem.learnPackage";
      description = "Enable university/work package (Office and Rocket Chat)";
      default = false;
      items = {
        rocketchat.packages  = [ p_u.rocketchat-desktop ];
        libreoffice.packages = [ p_u.libreoffice ];
      };
    })

    # GROUP 2 DEFAULT PACKAGE
    (mkGroup {
      path = "mySystem.defaultPackage";
      description = "Installing default desktop apps"; 
      default = true;
      items = {
        browsers.packages  = with p_u; [ firefox chromium ];
        obsidian.packages  = [ p_u.obsidian ];
        bottles.packages   = [ p_u.bottles ];
        yazi.packages      = [ p_u.yazi ];
        mpv.packages       = [ p_u.mpv ];
        ayugram.packages   = [ p_u.ayugram-desktop ];
        localsend.packages = [ p_u.localsend ];
        ghostty.packages     = [ p_u.ghostty ];
      };
    })
  ];
}