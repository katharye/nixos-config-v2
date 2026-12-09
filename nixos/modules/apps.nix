{ pkgsSet, mkGroup, inputs, ...}:
let
  p_s = pkgsSet.stable;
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
        ghostty.packages   = [ p_u.ghostty ];
        yazi.packages      = [ p_u.yazi ];
        mpv.packages       = [ p_u.mpv ];

        obsidian.packages  = [ p_u.obsidian ];
        localsend.config   = { programs.localsend.enable = true; };

        bottles.packages   = [ p_u.bottles ];

        nautilus = {
          config.services.gvfs.enable = true;
          packages = [ p_s.nautilus ];
        };
        fileRoller.programs  = [ p_s.fileRoller ];  
      };
    })

    # GROUP 3 APPS FOR INTERNET USAGE
    (mkGroup {
      path = "mySystem.internetPackage";
      description = "Installing apps for internet usage"; 
      default = false;
      items = {
        browsers.packages = [ p_u.chromium ];
        ayugram.packages     = [ p_u.ayugram-desktop ];
        qbittorrent.programs = [ p_u.qbittorrent ];
        thunderbird.programs = [ p_u.thunderbird ];
        bitwarden.programs   = [ p_s.bitwarden-desktop ];
      };
    })   

    # GROUP 4 CREATIVE APPS
    (mkGroup {
      path = "mySystem.creativePackage";
      description = "Installing creative apps"; 
      default = false;
      items = {
        obsStudio.packages = [ p_u.obs-studio ];
        pinta.packages     = [ p_u.pinta ];
        gimp.packages      = [ p_u.gimp ];
      };
    })

    # GROUP 5 UNIVRESITY APPS
    (mkGroup {
      path = "mySystem.universityPackage";
      description = "Installing apps required by my univresity"; 
      default = false;
      items = {
        pgmodeler.packages = [ p_s.pgmodeler ];
      };
    })
  ];
}