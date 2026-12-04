{ username, ... }:

{
  programs.git = {
    enable = true;
    settings.user = {
      name  = "${username}";
      email = "multiden007@gmail.com";
    };
  };
}