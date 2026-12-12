{
  description = "Dracovolodeus flake setup.";

  inputs = {

    nixpkgs = {
      type = "github";
      owner = "nixos";
      repo = "nixpkgs";
      ref = "nixos-unstable";
    };

    home-manager = {
      flake = true;
      type = "github";
      owner = "nix-community";
      repo = "home-manager";
      ref = "master";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    haumea = {
      flake = true;
      type = "github";
      owner = "nix-community";
      repo = "haumea";
    };

    freesmlauncher = {
      flake = true;
      type = "github";
      owner = "freesmteam";
      repo = "freesmlauncher";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    niri-float-sticky = {
      flake = true;
      type = "github";
      owner = "probeldev";
      repo = "niri-float-sticky";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      nixpkgs,
      home-manager,
      haumea,
      ...
    }@inputs:
    let
      inherit (nixpkgs) lib;

      hosts = {
        # Asus Tuf A15
        tuf = {
          stateVersion = "25.11";
          system = "x86_64-linux";
        };
      };

      users = {
        draco = {
          homeStateVersion = "25.11";
          system = "x86_64-linux";
        };
      };

      modules = haumea.lib.load {
        src = ./features/modules;
        loader = haumea.lib.loaders.path;
      };
      hostsModules = modules.hosts;
      hmModules = modules.home-manager;

      flakePackagesOverlay =
        final: prev:
        assert !(prev ? flake);
        {
          flake = haumea.lib.load {
            src = ./features/packages;
            loader = haumea.lib.loaders.callPackage;
            inputs =
              builtins.removeAttrs final [
                "self"
                "super"
                "root"
              ]
              // {
                inherit inputs;
              };
          };
        };

      mkHomePkgs = system: nixpkgs.legacyPackages.${system}.extend flakePackagesOverlay;

    in
    {
      nixosConfigurations = lib.mapAttrs (
        hostName: host:
        lib.nixosSystem {
          inherit (host) system;
          modules = [
            { nixpkgs.overlays = [ flakePackagesOverlay ]; }
            ./features/hosts/${hostName}/configuration.nix
          ];
          specialArgs = {
            inherit inputs hostsModules hostName;
            inherit (host) stateVersion;
          };
        }
      ) hosts;

      homeConfigurations = lib.mapAttrs (
        user: profile:
        home-manager.lib.homeManagerConfiguration {
          pkgs = mkHomePkgs profile.system;
          modules = [
            ./features/users/${user}/home-manager/home.nix
            ./features/modules/home-manager/themes
          ];
          extraSpecialArgs = {
            inherit inputs hmModules user;
            inherit (profile) homeStateVersion;
          };
        }
      ) users;
    };
}
