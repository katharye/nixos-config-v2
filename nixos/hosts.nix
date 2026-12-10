inputs: shared: 

let
  mkHost = host:
    let
      nixpkgsInput = host.nixpkgs or "nixpkgs";
    in
    {
      name = host.hostname;
      value = inputs.${nixpkgsInput}.lib.nixosSystem {
        
        inherit (shared) system;
        
        specialArgs = {
          inherit inputs;
          inherit (host) hostStateVersion hostname;
          inherit (shared) username mkGroup;

          pkgsSet = import ./pkgsSetup.nix {
            inherit inputs;
            inherit (shared) system;
            stableInput = nixpkgsInput;
          };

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
    };
in

builtins.listToAttrs (map mkHost shared.hosts)