{ mkWebApp, ...}:

{
  xdg.desktopEntries = {
    school21 = mkWebApp {
      name = "School 21";
      url = "https://platform.21-school.ru";
      icon = {
        domain = "21-school.ru";
        hash = "sha256-6dtk883OrI7F8HTsoUtYE4NzG8//s8jSkRKMgjcjKDg=";
      };
    };

    guap = mkWebApp {
      name = "ГУАП ЛК (SUAI LK)";
      url = "https://pro.guap.ru/inside/profile";
      icon = {
        domain = "pro.guap.ru";
        hash = "sha256-HwpBmtTu3P5ESrD329DeOjd2hHehDNouxBAk3M6bKJw=";
      };
    };

    nix-search = mkWebApp {
      name = "Nix Search";
      url = "https://search.nixos.org";
      icon = {
        domain = "search.nixos.org";
        hash = "sha256-CLhbbXCvvqAjLDGE9o+/I1YslEsxyvfj1fAOz8nMQQM=";
      };
    };
  };
}
