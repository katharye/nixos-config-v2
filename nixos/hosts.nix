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
        ./hosts/${host.hostname}/hardware-configuration.nix

        ./modules

        # disko configuration
        inputs.disko.nixosModules.disko
        ./hosts/${host.hostname}/disko.nix
      ];
    };
  }
) {} shared.hosts
