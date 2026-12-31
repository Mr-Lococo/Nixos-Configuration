{
  description = "Lococo's Nixos Configurations";

  inputs = {
     nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11"; ## stable package
     nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable"; ## unstable package

     ## home manager
     home-manager = {
	    url = "github:nix-community/home-manager/release-26.11";
	    inputs.nixpkgs.follows = "nixpkgs"; ## uses stable package
     };

    ## hardware
    hardware-config = {
      url = "path:/etc/nixos-hardware";
      flake = false;
    };

  };

  outputs = { nixpkgs, nixpkgs-unstable, home-manager, hardware-config,... } @ inputs:
    let
      system = "x86_64-linux";
      hostname = "nixos-pc";
      username = "lococo";
      ## stable package
      pkgs-stable = import nixpkgs {
        inherit system;
        config.allowUnfree = true;
      };
      ## unstable package
      pkgs-unstable = import nixpkgs-unstable {
        inherit system;
        config.allowUnfree = true;
      };
    in
    {
      nixosConfigurations.${hostname} = nixpkgs.lib.nixosSystem { ## build on stable
        inherit system;
        specialArgs = { inherit inputs pkgs-unstable pkgs-stable hardware-config; };
        modules = [
          ./configuration.nix
          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.extraSpecialArgs = { inherit inputs pkgs-unstable pkgs-stable username; };
            home-manager.users.${username} = import ./Home/${username}/default.nix;
          }
        ];
      };
    };
}
