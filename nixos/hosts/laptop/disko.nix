{
  disko.devices = {
    disk = {
      my-disk = {
        device = "/dev/disk/by-id/ata-SAMSUNG_MZNTE512HMJH-000H1_S1EKNYAG913353"; #"/dev/nvme0n1";
        type = "disk";
        content = {
          type = "gpt";
          partitions = {
            ESP = {
              type = "EF00";
              size = "1G";
              content = {
                type = "filesystem";
                format = "vfat";
                mountpoint = "/boot";
                mountOptions = [ "umask=0077" ];
              };
            };

	          swap = {
	            size = "16G";
	            content = {
		            type = "swap";
		            resumeDevice = true;
	            };
	          };

            root = {
              size = "100%";
              content = {
                type = "filesystem";
                format = "btrfs";
                mountpoint = "/";
              };
            };
          };
        };
      };
    };
  };
}
