{
  description = "A Nix flake for a Node.js project using pnpm";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-25.11";
  };

  outputs = { self, nixpkgs, ... }: let
    system = "x86_64-linux";  # Adjust based on your architecture
  in {
    devShells."${system}".default = let
      pkgs = import nixpkgs { inherit system; };
    in pkgs.mkShell {
      buildInputs = [
        pkgs.nodejs
        pkgs.pnpm
      ];

      shellHook = ''
        echo "Node version: $(node --version)"
        echo "pnpm version: $(pnpm --version)"
      '';
    };
  };
}

