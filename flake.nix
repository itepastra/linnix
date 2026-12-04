{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";
    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    mac-style-plymouth = {
      url = "github:SergioRibera/s4rchiso-plymouth-theme";
      flake = false;
    };
    fluent-icon-theme-src = {
      url = "github:vinceliuice/Fluent-icon-theme";
      flake = false;
    };
    fluent-kde = {
      url = "github:vinceliuice/Fluent-kde";
      flake = false;
    };
  };

  outputs =
    { self, nixpkgs, ... }@inputs:
    {
      nixosConfigurations = {
        linnix = nixpkgs.lib.nixosSystem {
          specialArgs = { inherit inputs; };
          modules = [ ./linnix/configuration.nix ];
        };
      };
    };
}
