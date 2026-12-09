{ mkGroup, username, ... }:

{
  imports = [
    (mkGroup {
      path = "mySystem.maintenance";
      description = "System maintenance";
      default = false;
      items = {
        autoUpgrade = {
          description = "Automatic system upgrade";
          config = {
            system.autoUpgrade = {
              enable = true;
              flake = "/home/${username}/nix";
              flags = [ "--update-input" "nixpkgs" "--no-write-lock-file" ];
              dates = "00:00";
              randomizedDelaySec = "30min";
              operation = "boot";
              allowReboot = false;
            };
          };
        };

        garbageCollector = {
          description = "Automatic garbage collection";
          config = {
            nix.gc = {
              automatic = true;
              dates = "weekly";
              randomizedDelaySec = "1h";
              options = "--delete-older-than 14d";
            };
            nix.optimise = {
              automatic = true;
              dates = [ "weekly" ];
            };
          };
        };
      };
    })
  ];
}