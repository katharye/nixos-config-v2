{ mkGroup, pkgsSet, username, ... }:
{
  imports = [
    (mkGroup {
      path = "mySystem.devopsUtils";
      description = "DevOps utilities";
      default = false;
      items = {
        docker = {
          packages = [ pkgsSet.unstable.dockle ];
          config = {
            virtualisation.docker.enable = true;
            users.users.${username}.extraGroups = [ "docker" ];
          };
        };
      };
    })
  ];
}

