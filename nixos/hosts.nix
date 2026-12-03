inputs: shared: 

let 
  inherit (inputs.nixpkgs.lib) nixosSystem foldl';
in

foldl' (configs: host: 
  configs // {
    "${host.hostname}" = nixosSystem {
      
      inherit (shared) system;
      
      specialArgs = {
        inherit inputs;
        inherit (host) hostStateVersion hostname;
        inherit (shared) username pkgsSet mkGroup;
      };

      modules = [
        # system configuration
        ./hosts/${host.hostname}/configuration.nix

        # disko configuration
        inputs.disko.nixosModules.disko
        ./hosts/${host.hostname}/disko.nix

        # nix-flatpak
        inputs.nix-flatpak.nixosModules.nix-flatpak

        # dms plugin registry setup
        inputs.dms-plugin-registry.nixosModules.default
      ];
    };
  }
) {} shared.hosts