{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
<<<<<<< HEAD
    disko = {
      url = "github:nix-community/disko";
      inputs = {
        nixpkgs.follows = "nixpkgs";
=======
    fluent-kde = {
      url = "github:vinceliuice/Fluent-kde";
      flake = false;
    };
  };
  outputs = { self, nixpkgs, ... }@inputs: {
    nixosConfigurations = {
      linnix = nixpkgs.lib.nixosSystem {
        specialArgs = { inherit inputs; };
        modules = [ ./linnix/configuration.nix ];
>>>>>>> 691095a (stuff)
      };
    };
  };
  outputs =
    { self, nixpkgs, ... }@inputs:
    {
      nixosConfigurations = {
        linnix = nixpkgs.lib.nixosSystem {
          specialArgs = {
            inherit inputs;
          };
          modules = [ ./linnix/configuration.nix ];
        };
      };
    };
}
