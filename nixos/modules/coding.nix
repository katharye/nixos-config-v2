{ mkGroup, pkgsSet, ... }:
let
  p = pkgsSet.unstable;
in
{
  imports = [
    (mkGroup {
      path = "mySystem.codingStuff";
      description = "Software for programming";
      default = false;
      items = {
        # компиляторы и сборка
        cpp.packages = with p; [ gcc gnumake pkg-config binutils clang-tools ];

        python.packages = [ p.python3 ];

        typst.packages = [ p.typst ];

        git.packages = [ p.lazygit ];

        direnv.config.programs.direnv = {
          enable = true;
          nix-direnv.enable = true;
        };

        vscodium.packages = [ p.vscodium ];
      };
    })
  ];
}