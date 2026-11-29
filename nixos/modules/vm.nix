{ mkGroup, pkgsSet, username, ... }:
let
  p = pkgsSet.stable;
in
{
  imports = [
    (mkGroup {
      path = "mySystem.vm";
      description = "Virtual machines (QEMU/KVM, libvirt, seamless windows)";
      default = false;
      items = {
        qemu = {
          packages = with p; [
            virt-viewer      # SPICE/VNC-клиент
            virtio-win       # драйверы для Windows-гостей (ISO)
          ];
          config = {
            virtualisation.libvirtd = {
              enable = true;
              qemu = {
                swtpm.enable = true;   # TPM, нужен Windows 11
                # UEFI (OVMF) в актуальных nixpkgs доступен из коробки
              };
            };
            virtualisation.spiceUSBRedirection.enable = true;
            programs.virt-manager.enable = true;
            users.users.${username}.extraGroups = [ "libvirtd" ];
          };
        };

        # окна гостевых приложений как обычные окна хоста
        seamless.packages = with p; [
          freerdp     # RemoteApp для Windows-гостей
          waypipe     # отдельные окна Linux-гостей через ssh
        ];

        virtualBox.config = {
          virtualisation.virtualbox.host.enable = true;
          users.users.${username}.extraGroups = [ "vboxusers" ];
        };
      };
    })
  ];
}