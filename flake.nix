{
  description = "My NixOS configuration <3";

  inputs = {
    
    nixpkgs-unstable.url = "github:nixos/nixpkgs/nixos-unstable";
    nixpkgs.url          = "github:nixos/nixpkgs/nixos-26.05";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    dms = {
      url = "github:duxlabs-dev/dux-shell/stable";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-flatpak.url = "github:gmodena/nix-flatpak/?ref=latest";

  };

  outputs = { self, nixpkgs, home-manager, ... }@inputs:

    let
      shared = import ./nixos/shared.nix inputs;
    in 
    {
      nixosConfigurations = import ./nixos/hosts.nix inputs shared;
      homeConfigurations  = import ./nixos/users.nix inputs shared;
  };
}
