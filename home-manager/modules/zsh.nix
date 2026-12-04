{ config, ... }:

{
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    shellAliases =
      let
        flakeDir = "${config.home.homeDirectory}/nix";
        scriptDir = "${config.home.homeDirectory}/Scripts";
      in
      {
        upd = "nix flake update --flake ${flakeDir}";
        upg = "sudo nixos-rebuild switch --flake ${flakeDir}";

        hms = "home-manager switch --flake ${flakeDir}";

        ff = "fastfetch";
        c = "code";
        az = "yazi .";
        yz = "yazi .";

        ls = "eza --icons=auto -1 --git-ignore";
        la = "ls -a";
        ll = "ls -l";
        l = "ls -lah";
        tree = "eza --icons=auto --git-ignore --tree";

        ".." = "cd ..";
        "..." = "cd ../..";
        md = "mkdir -p";

        gst = "git status";
        gps = "git push";
        gpl = "git pull";
        gcm = "git commit -m";
        gco = "git checkout";

        rm = "rm -i";
        cp = "cp -i";
        mv = "mv -i";

        direnvAllow = "echo 'use flake' > .envrc && direnv allow";

        y = "${scriptDir}/youtube_search.sh";
        f = "${scriptDir}/search.sh";
        printall = "${scriptDir}/printall.sh";

        vpn      = "systemctl start wg-quick-wg0";
        vpn-off  = "systemctl stop wg-quick-wg0";
        vpn-stat = "systemctl status wg-quick-wg0";
        vpn-log  = "journalctl -u wg-quick-wg0 -f";
      };

    history.size = 10000;
    history.path = "${config.xdg.dataHome}/zsh/history";

    initContent = ''
      rb() { sudo nixos-rebuild switch --flake "$HOME/nix#$1"; }
    '';
  };

  programs.starship.enable = true;
  programs.eza.enable = true;
}