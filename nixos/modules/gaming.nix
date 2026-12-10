{ inputs, lib, pkgs, mkGroup, pkgsSet, username, ... }:
let
  s = pkgsSet.stable;
  u = pkgsSet.unstable;

  # правило доступа к hidraw: по USB и по Bluetooth, через uaccess (доступ получает пользователь за сессией)
  hidrawRule = id:
    let
      ids = lib.splitString ":" id;
      vid = builtins.elemAt ids 0;
      pid = builtins.elemAt ids 1;
    in ''
      KERNEL=="hidraw*", ATTRS{idVendor}=="${vid}", ATTRS{idProduct}=="${pid}", TAG+="uaccess"
      KERNEL=="hidraw*", KERNELS=="*${lib.toUpper vid}:${lib.toUpper pid}*", TAG+="uaccess"
    '';

  # Steam Input должен видеть эти контроллеры как джойстики
  steamInputRule = id:
    let
      ids = lib.splitString ":" id;
      vid = builtins.elemAt ids 0;
      pid = builtins.elemAt ids 1;
    in ''
      SUBSYSTEM=="input", ATTRS{idVendor}=="${vid}", ATTRS{idProduct}=="${pid}", ENV{ID_INPUT_JOYSTICK}=="1", TAG+="steam-controller", ENV{STEAM_INPUT_ENABLE}="1"
    '';

  gamepadUdev =
    lib.concatMapStrings hidrawRule [
      "057e:2009"  # Switch Pro / Nyxi Wizard 2
      "057e:2006"  # Joy-Con L
      "057e:2007"  # Joy-Con R
      "057e:200e"  # Joy-Con Charging Grip
      "045e:02ea" "045e:02dd" "045e:0b00" "045e:0b05" "045e:0b12" "045e:0b13"  # Xbox One
      "045e:0b20" "045e:0b21" "045e:0b22"                                       # Xbox Series X|S
      "045e:028e"  # Xbox 360
      "04b4:2412"  # Flydigi Vader 4 Pro
      "2dc8:6012"  # 8BitDo Ultimate 2
    ]
    + lib.concatMapStrings steamInputRule [ "057e:2009" "04b4:2412" ];
in
{
  imports = [
    inputs.cachyos.nixosModules.cachyos-eac
    inputs.cachyos.nixosModules.epic-eac

    (mkGroup {
      path = "mySystem.gaming";
      description = "Utils for gaming";
      default = false;
      items = {
        steam = {
          packages = [ u.steam-run ];
          config.programs.steam = {
            enable = true;
            package = u.steam;
            remotePlay.openFirewall = true;

            gamescopeSession = {
              enable = true;
              args = [
                "-W" "1920" "-H" "1080" "-r" "60"  # разрешение и частота
                # "--hdr-enabled"                  # если монитор и драйвер умеют HDR
              ];
              # env = { };
              # steamArgs = [ ]; 
            };
          };
        };

        lutris.packages = [ u.lutris ];

        gamepadSupport = {
          packages = with u; [ gamescope protonup-qt SDL2 jstest-gtk evtest antimicrox ];
          config = {
            boot.kernelModules = [ "uinput" "hid_nintendo" ];
            boot.kernelParams = [ "usbhid.quirks=0x057e:0x2009:0x80000000" ];  # Switch Pro Controller
            hardware.steam-hardware.enable = true;
            services.udev.extraRules = gamepadUdev;
          };
        };
        
        xpadneo.config.hardware.xpadneo.enable = true;

        vencord.packages = [
          (u.discord.override { withOpenASAR = true; withVencord = true; })
        ];

        sunshine.config = {
          services.sunshine = {
            enable = true;
            autoStart = true;
            capSysAdmin = true;
            openFirewall = true;
          };
          users.groups.uinput = { };
          services.udev.extraRules = ''
            KERNEL=="uinput", GROUP="uinput", MODE="0660", OPTIONS+="static_node=uinput"
          '';
          users.users.${username}.extraGroups = [ "uinput" ];
        };

        moonlight.packages = [ u.moonlight-qt ];
        
        prismlauncher.packages = [ u.prismlauncher ];

        sober.config = {
          mySystem.flatpak.enable = true;
          services.flatpak.packages = [ "org.vinegarhq.Sober" ];
        };

        protonplus.config = {
          mySystem.flatpak.enable = true;
          services.flatpak.packages = [ "com.vysp3r.ProtonPlus" ];
        };

        gamescope.config.programs.gamescope = {
          enable = true;
          capSysNice = false;
        };

        steamAchievementManager.packages = [
          inputs.steam-achievement-manager.packages.${pkgs.stdenv.hostPlatform.system}.default
        ];

        eac.config = {
          nixpkgs.overlays = [ inputs.cachyos.overlays.pinned ];

          # подписанный загрузчик в основной системе
          cachyos-eac.enableBootloader = true;

          # EAC-ядро и сервис только в отдельной записи меню
          specialisation.eac-gaming.configuration = {
            cachyos-eac.enable = true;
            services.epic-eac.enable = true;
            hardware.xpadneo.enable = lib.mkForce false;  # внешние модули ядра EAC не терпит
          };
        };
      };
    })
  ];
}