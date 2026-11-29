{ inputs, system }:

let
  config = { allowUnfree = true; };
  pkgs-stable   = import inputs.nixpkgs          { inherit system config; };
  pkgs-unstable = import inputs.nixpkgs-unstable { inherit system config; };
in
{
  stable   = pkgs-stable;
  unstable = pkgs-unstable;
}