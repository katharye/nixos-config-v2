inputs:

let
  system = "x86_64-linux";
  lib = inputs.nixpkgs.lib;
  pkgsSet  = import ./pkgsSetup.nix { inherit inputs system; };

in
{
  inherit system pkgsSet;
  homeStateVersion = "26.05";

  username = "katharye";

  mkGroup  = import ./lib/mkGroup.nix lib;
  mkWebApp = import ./lib/mkWebApp.nix { pkgs = pkgsSet.stable; inherit lib; };


  hosts = [
    { hostname = "laptop"; hostStateVersion = "26.05"; }
    { hostname = "homepc"; hostStateVersion = "26.11"; nixpkgs = "cachyNixpkgs"; }
    #{ hostname = "server"; hostStateVersion = "26.11"; }
  ];
}