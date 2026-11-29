{ lib, mkGroup, pkgsSet, username, ... }:
let
  p = pkgsSet.stable;
 
  # имена AmneziaWG-интерфейсов; конфиг каждого лежит в /etc/amnezia/<имя>.conf
  vpns = [ "wg0" "wg1"]; 
 
  unitOf = name: "wg-quick-${name}.service";
 
  # перезапуск ОДНОГО туннеля при подключении к сети / смене адреса
  mkRestartScript = name: p.writeShellScript "awg-restart-${name}" ''
    iface="$1"
    action="$2"
 
    # не реагировать на сами туннели и loopback
    case "$iface" in ${lib.concatStringsSep "|" vpns}|lo) exit 0 ;; esac
 
    case "$action" in
      up|dhcp4-change|dhcp6-change)
        # try-restart: перезапускает, только если туннель уже запущен
        # (выключенный вручную VPN обратно не включится)
        /run/current-system/sw/bin/systemctl --no-block try-restart ${unitOf name}
        ;;
    esac
  '';
 
  mkVpnItem = name: {
    description = "AmneziaWG tunnel ${name}";
    config = {
      # sudo install -m 600 -o root -g root ${name}.conf /etc/amnezia/${name}.conf
      networking.wg-quick.interfaces.${name} = {
        type = "amneziawg";
        configFile = "/etc/amnezia/${name}.conf";
        autostart = true;
      };
 
      # рестарт при обновлении сети
      networking.networkmanager.dispatcherScripts = [
        { type = "basic"; source = mkRestartScript name; }
      ];
 
      # управление туннелем без пароля (для хоткея):
      # systemctl is-active --quiet wg-quick-<имя> && systemctl stop wg-quick-<имя> || systemctl start wg-quick-<имя>
      security.polkit.extraConfig = ''
        polkit.addRule(function(action, subject) {
          if (action.id == "org.freedesktop.systemd1.manage-units" &&
              action.lookup("unit") == "${unitOf name}" &&
              subject.isInGroup("wheel")) {
            return polkit.Result.YES;
          }
        });
      '';
    };
  };
in
{
  imports = [
    # GROUP 1: NETWORK
    (mkGroup {
      path = "mySystem.network";
      description = "Networking";
      default = true;
      items = {
        networkManager.config = {
          networking.networkmanager.enable = true;
          users.users.${username}.extraGroups = [ "networkmanager" ];
        };
 
        resolved.config.services.resolved.enable = true;
      };
    })
 
    # GROUP 1.1: VPN. Пункт на каждый туннель: mySystem.network.vpn.<имя>.enable
    (mkGroup {
      path = "mySystem.network.vpn";
      parent = "mySystem.network";
      description = "VPN";
      items = lib.genAttrs vpns mkVpnItem // {
        clash-verge.config = {
          programs.clash-verge = {
            enable = true;
            serviceMode = true;
            tunMode = true;
            autoStart = true;
            group = "wheel";
          };
        };
      };
    })
  ];
}
 