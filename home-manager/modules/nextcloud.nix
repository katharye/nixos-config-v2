{ config, ... }:
{
  programs.rclone = {
    enable = true;
    remotes.nextcloud = {
      config = {
        type = "webdav";
        url = "https://nextcloud.dev-gyuniku.ru/remote.php/dav/files/katharye";
        vendor = "nextcloud";
        user = "katharye";
      };
      secrets.pass = "${config.home.homeDirectory}/.secrets/nextcloud-pass";  # файл с паролем приложения

      mounts = {
        "/" = {   # путь внутри Nextcloud
          enable = true;
          autoMount = true;  # монтировать при входе
          mountPoint = "${config.home.homeDirectory}/Nextcloud";
          options = {
            vfs-cache-mode = "full";       # читать по требованию и кэшировать
            vfs-cache-max-size = "20G";    # потолок кэша на диске
            vfs-cache-max-age = "72h";     # сколько держать скачанное
            dir-cache-time = "5m";         # как часто обновлять список файлов
          };
        };
      };
    };
  };

  services.nextcloud-client = {
    enable = true;
    startInBackground = true;
  };
  services.gnome-keyring.enable = true;
}