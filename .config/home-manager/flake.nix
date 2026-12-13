{
  description = "Home Manager configuration of jacob";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nix-index-database = {
      url = "github:nix-community/nix-index-database";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    bookokrat.url = "github:bugzmanov/bookokrat";
  };

  outputs = {
    self,
    nixpkgs,
    home-manager,
    nix-index-database,
    bookokrat,
    ...
  }: let
    system = "x86_64-linux";
    pkgs = nixpkgs.legacyPackages.${system};
  in {
    homeConfigurations."jdm" = home-manager.lib.homeManagerConfiguration {
      inherit pkgs;

      # Specify your home configuration modules here, for example,
      # the path to your home.nix.
      modules = [
        nix-index-database.homeModules.default
        ./home.nix
      ];

      extraSpecialArgs = { inputs = self.inputs; };
    };
  };
}
