{
  description = "My NixOS configuration for a Cybersecurity, Development and Gaming Workstation";

  inputs = {
	nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11"; ## the stable packages
	nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable"; ## the unstable packages

	## hardware
	hardware-config = {
	  url = "path:/etc/nixos-hardware";
	  flake = false;
	};

	## home manager
	home-manager = {
	  url = "github:nix-community/home-manager/release-26.11"; 
	  inputs.nixpkgs.follows = "nixpkgs"; ## uses stable packages
	};
  };

  outputs = inputs@{ self, nixpkgs, nixpkgs-unstable, home-manager, hardware-config, ... }:
    let
	hostname = "nixos-pc";
	username = "lococo";
	system = "x86_64-linux";
	pkgs-stable = import nixpkgs {
		inherit system;
		config.allowUnfree = true;
	};
	pkgs-unstable = import nixpkgs-unstable {
		inherit system;
		config.allowUnfree = true;
	};
    in {
	nixosConfigurations.${hostname} = nixpkgs.lib.nixosSystem { ## building the configuration on stable packages 26.11
	  inherit system;

	  specialArgs = {
	    inherit pkgs-stable pkgs-unstable hardware-config;  ## we send the stable and unstable packs (also hardware-config)
	  };
	
	  modules = [
		{
			nixpkgs.config.allowUnfree = true;
		}
		./modules/packages.nix
		./configuration.nix 
		./modules/gaming.nix
		./modules/development.nix
		./modules/services.nix
		./modules/virtualisation.nix

		home-manager.nixosModules.home-manager
		{
		  home-manager.useGlobalPkgs = true;
		  home-manager.useUserPackages = true; 
		  home-manager.extraSpecialArgs = { inherit pkgs-unstable pkgs-stable ; }; ## we also send the packs to home.nix
		  home-manager.users.${username} = ./home.nix; ## we specify what user uses what configuration
		}
		./modules/users.nix
	  ];
	};
       };

} 
