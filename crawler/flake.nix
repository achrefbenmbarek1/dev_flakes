{
  description = "Playwright dev environment on Arch via Nix";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    nur = {
      url = "github:nix-community/NUR";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, nur, ... }:
    let
      pkgs = import nixpkgs {
        system = "x86_64-linux";
        overlays = [ nur.overlay ];
      };
    in {
      devShells.x86_64-linux.default = pkgs.mkShell {
        # Supply the exact sonames Playwright wants
        buildInputs = with pkgs; [
          black
          isort
          pyright
          python312Packages.flake8
        ];
      };
    };
}

