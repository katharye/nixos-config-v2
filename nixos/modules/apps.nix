{ pkgsSet, mkGroup, ...}:
let
  p_u = pkgsSet.unstable;
  p_s = pkgsSet.stable;
in
{
  imports = [
    (mkGroup {
      path = "mySystem.";
      # description = "";
      default = false;
      items = {
        item1 = {
          packages = [  ];
          config = {  };
        };
      };
    })
  ];
}