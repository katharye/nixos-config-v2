inputs: shared:

let 
  inherit (inputs.home-manager.lib) homeManagerConfiguration;
  profile = shared.username;
in

{
  ${profile} = homeManagerConfiguration {
    
    
    pkgs = shared.pkgsSet.stable;
    
    extraSpecialArgs = {
      inherit inputs;
      inherit (shared) homeStateVersion pkgsSet mkWebApp username;
      inherit profile;
    };

    modules = [
      ../home-manager/profiles/${profile}/home.nix      
      ../home-manager/modules      
    ];
  };
}