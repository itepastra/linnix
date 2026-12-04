{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };
  outputs = { self, nixpkgs, ... }: {
    nixosConfigurations = {
      linnix = nixpkgs.lib.nixosSystem {
        modules = [ ./linnix/configuration.nix ];
      };
    };
  };
}
