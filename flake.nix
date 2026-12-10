{
  description = "NixOS for the systems of LESS BOMBS!";

  outputs = inputs@{ nixpkgs, ... }:
    let
      mylib = import ./lib { inherit inputs; };
      myvars = import ./vars {inherit (nixpkgs) lib; };
      mkHost = hostname: extra: mylib.mkSys ({
        inherit hostname mylib myvars;
        system = "x86_64-linux";
      } // extra);
    in {
      nixosConfigurations = {

        worldlimit = mkHost "worldlimit" {};
        test-client = mkHost "test-client" {};

        /*
        verdantpaths = mkHost "verdantpaths" {};
        citrinewoods = mkHost "citrinewoods" {};
        */

      };

      # todo: more elegant way of specifying formatter
      formatter.x86_64-linux = nixpkgs.legacyPackages.x86_64-linux.nixfmt-tree; 
    };

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";

    nixos-hardware = {
      url = "github:NixOS/nixos-hardware";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    plasma-manager = {
      url = "github:nix-community/plasma-manager";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.home-manager.follows = "home-manager";
    };

    nix-flatpak.url = "github:gmodena/nix-flatpak/?ref=latest";

    nix-vscode-extensions = {
      url = "github:nix-community/nix-vscode-extensions";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    helium = { # todo: replace
      url = "github:schembriaiden/helium-browser-nix-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    /*
    iloader = {
      url = "github:nab138/iloader";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };
    */
  };
}
