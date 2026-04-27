{
  description = "Dev environment for PHP and Laravel";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
  };

  outputs = { self, nixpkgs }:
  let
    system = "x86_64-linux";
    pkgs = nixpkgs.legacyPackages.${system};
  in {
    devShells.${system}.default = pkgs.mkShell {
      buildInputs = with pkgs; [
        php82
        php82Packages.composer
        nodejs  # Include Node.js for running Vite
        # php84Packages.php-codesniffer   # PHP CodeSniffer as a linter
        # php84Packages.phpstan # PHP static analysis tool
        phpactor
      ];
    };
  };
}
