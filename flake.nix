{
  description = "Akrom's NixOS - Niri + Monolith + DriftWM + Home Manager";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    monolith = {
      url = "github:apolloKapa/monolith";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    driftwm = {
      url = "github:malbiruk/driftwm";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    antigravity-nix = {
      url = "github:jacopone/antigravity-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, home-manager, monolith, driftwm, antigravity-nix, ... }@inputs: {
    nixosConfigurations.nixosbtw =
      nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";

        specialArgs = { inherit inputs; };

        modules = [
          ./hosts/nixosbtw/configuration.nix
          monolith.nixosModules.default
          driftwm.nixosModules.default
          home-manager.nixosModules.home-manager

          {
            programs.monolith = {
              enable = true;

              # Pertahankan SDDM yang sekarang
              loginScreen = false;

              # Gunakan Dolphin yang sudah terpasang
              fileManager = "strata";
            };

            home-manager = {
              useGlobalPkgs = true;
              useUserPackages = true;
              backupFileExtension = "backup";
              users.akrom = import ./home/akrom;
            };
          }
        ];
      };

    devShells.x86_64-linux = let
      pkgs = nixpkgs.legacyPackages.x86_64-linux;
    in {
      nyxara-os = import ./shells/nyxara-os.nix { inherit pkgs; };
    };
  };
}
