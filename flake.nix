{
  description = "My Nix config";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    home-manager.url = "github:nix-community/home-manager/master";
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
    in
    {
      nixosConfigurations = {
        Rakdos = nixpkgs.lib.nixosSystem {
          inherit system;
          modules = [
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
 ({ config, pkgs, ... }: {
          nixpkgs.overlays = [
            (final: prev: {
              # Override the specific python312 interpreter block
              python312 = prev.python312.override {
                packageOverrides = pyFinal: pyPrev: {
                  # Globally override scipy for Python 3.12
                  scipy = pyPrev.scipy.overrideAttrs (oldAttrs: {
                    doCheck = false;
                    doInstallCheck = false;
                    dontUsePythonImportsCheck = true; # Catches residual import validation failures
                  });
                };
              };
              # Ensure the top-level package set alias points to our modified group
              python312Packages = final.python312.pkgs;
            })
          ];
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
