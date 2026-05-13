{
description = "My system config";

inputs = {
	nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
	
	home-manager = {
		url = "github:nix-community/home-manager";
		inputs.nixpkgs.follows = "nixpkgs";
	};

	# oxwm = {
	# 	url = "github:tonybanters/oxwm";
	# 	inputs.nixpkgs.follows = "nixpkgs";
	# };

	helium = {
		url = "github:schembriaiden/helium-browser-nix-flake";
		inputs.nixpkgs.follows = "nixpkgs";
	};

	stylix = {
		url = "github:danth/stylix";
		inputs.nixpkgs.follows = "nixpkgs";
	};
};

outputs = inputs @ { self, nixpkgs, home-manager, helium, ...}: 
	let
		system = "x86_64-linux";
	in {
	nixosConfigurations.homepc = nixpkgs.lib.nixosSystem {
		inherit system;
		modules = [
			./configuration.nix
			home-manager.nixosModules.home-manager
			{
				home-manager = {
					useGlobalPkgs = true;
					useUserPackages = true;
					users.michael = import ./home.nix;
					backupFileExtension = "backup";
				};
			}
			inputs.stylix.nixosModules.stylix
			#./hiddify.nix
		];
		specialArgs = {
			inherit inputs;
		};
	};
	
	homeConfigurations.homepc = home-manager.lib.homeManagerConfiguration {
		pkgs = nixpkgs.legacyPackages.${system};
		modules = [ ./home.nix ];
	};

};

}
