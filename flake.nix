{
  description = "Akrom's NixOS - Niri + Monolith";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

    monolith = {
      url = "github:apolloKapa/monolith";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, monolith, ... }: {
    nixosConfigurations.nixosbtw =
      nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";

        modules = [
          ./hosts/nixosbtw/configuration.nix
          monolith.nixosModules.default

          {
            programs.monolith = {
              enable = true;

              # Pertahankan SDDM yang sekarang
              loginScreen = false;

              # Gunakan Dolphin yang sudah terpasang
              fileManager = "strata";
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
