{
  description = "My Nix config";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11";
    home-manager.url = "github:nix-community/home-manager/release-26.11";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs =
    {
      self,
      nixpkgs,
      home-manager,
      ...
    }@inputs:
    let
      system = "x86_64-linux";
      scipyBypassOverlay = final: prev: {
        python312 = prev.python312.override {
          packageOverrides = pyFinal: pyPrev: {
            scipy = pyPrev.scipy.overrideAttrs (oldAttrs: {
              doCheck = false;
              doInstallCheck = false;
              dontUsePythonImportsCheck = true; 
            });
          };
        };
        python312Packages = final.python312.pkgs;
      };
    in
    {
      nixosConfigurations = {
        Rakdos = nixpkgs.lib.nixosSystem {
          inherit system;
          modules = [
		{ nixpkgs.overlays = [ scipyBypassOverlay ]; }
            # Import the previous configuration.nix we used,
            # so the old configuration file still takes effect
            hosts/Rakdos/system/default.nix
            home-manager.nixosModules.home-manager
            {
              home-manager = {
                useGlobalPkgs = true;
                useUserPackages = true;
                users.daniel = import hosts/Rakdos/daniel/default.nix;
              };
            }
          ];
        };
        Azorius = nixpkgs.lib.nixosSystem {
          inherit system;
          modules = [
            # Import the previous configuration.nix we used,
            # so the old configuration file still takes effect
            hosts/Azorius/configuration.nix
          ];
        };
        Golgari = nixpkgs.lib.nixosSystem {
          inherit system;
          modules = [
            # Import the previous configuration.nix we used,
            # so the old configuration file still takes effect
            hosts/Golgari/system/default.nix
            home-manager.nixosModules.home-manager
            {
              home-manager = {
                useGlobalPkgs = true;
                useUserPackages = true;
                users.daniel = import hosts/Golgari/daniel/default.nix;
              };
            }
          ];
        };
      };
    };
}
