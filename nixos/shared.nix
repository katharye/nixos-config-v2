inputs:

let
  system = "x86_64-linux";
  lib = inputs.nixpkgs.lib;
in
{
  inherit system;
  homeStateVersion = "26.05";

  username = "katharye";

  pkgsSet  = import ./pkgsSetup.nix { inherit inputs system; };
  mkGroup  = import ./lib/mkGroup.nix lib;
  mkWebApp = import ./lib/mkWebApp.nix { pkgs = pkgsSet; inherit lib; };


  hosts = [
    { hostname = "laptop"; hostStateVersion = "26.05"; }
    #{ hostname = "homepc"; hostStateVersion = "26.11"; }
    #{ hostname = "server"; hostStateVersion = "26.11"; }
  ];
}