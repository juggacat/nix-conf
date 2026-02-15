{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    nur.url = "github:nix-community/NUR";
    nix-flatpak.url = "github:gmodena/nix-flatpak/?ref=latest";
    noctalia = {
      url = "github:noctalia-dev/noctalia-shell";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    hjem = {
      url = "github:feel-co/hjem";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { nixpkgs, hjem, nix-flatpak, ... } @ inputs:
    let
        system = "x86_64-linux";

        mkSystem = host:
            nixpkgs.lib.nixosSystem {
                inherit system;

                specialArgs = { inherit inputs host; };

                modules = [
                    ./hosts/${host}
                    ./configuration

                    hjem.nixosModules.default
                    nix-flatpak.nixosModules.nix-flatpak
                ];
        };
    in {
        nixosConfigurations = {
            art = mkSystem "art";
        };
    };
}
