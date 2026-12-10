{ inputs, system, stableInput ? "nixpkgs" }:

let
  config = { allowUnfree = true; };
  pkgs-stable   = import inputs.${stableInput}   { inherit system config; };
  pkgs-unstable = import inputs.nixpkgs-unstable { inherit system config; };
in
{
  stable   = pkgs-stable;
  unstable = pkgs-unstable;
}