{
  description = "My NixOS configuration";
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };
  outputs = { self, nixpkgs, home-manager, ... }: {
    nixosConfigurations.nixos-astra = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        ./modules/configuration.nix
        ./modules/sysapp.nix
        ./modules/apparmor.nix
        ./modules/filemanager.nix
        ./modules/fonts.nix
        ./modules/sway.nix
        home-manager.nixosModules.home-manager
        {
          home-manager = {
            useGlobalPkgs = true;
            useUserPackages = true;
            users.astra = import ./home.nix;
            backupFileExtension = "backup";
          };
        }
      ];
    };
  };
}
