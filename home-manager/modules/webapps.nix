{ mkWebApp, ...}:

{
  xdg.desktopEntries = {
    school21 = mkWebApp {
      name = "School 21";
      url = "https://platform.21-school.ru";
      icon = {
        domain = "platform.21-school.ru";
        #hash = 
      };
    };

    guap = mkWebApp {
      name = "ГУАП ЛК (SUAI LK)";
      url = "https://pro.guap.ru";
      icon = {
        domain = "pro.guap.ru";
        #hash = 
      };
    };

    nix-search = mkWebApp {
      name = "Nix Search";
      url = "https://search.nixos.org";
      icon = {
        domain = "search.nixos.org";
        #hash =
      };
    };
  };
}