{
  description = "Advent of Code in OCaml";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = {
    nixpkgs,
    flake-utils,
    ...
  }:
    flake-utils.lib.eachDefaultSystem (
      system: let
        pkgs = import nixpkgs {inherit system;};
        ocamlPackages = pkgs.ocamlPackages;
      in {
        devShells.default = pkgs.mkShell {
          packages = [
            ocamlPackages.ocaml
            ocamlPackages.dune_3
            ocamlPackages.ocaml-lsp
            ocamlPackages.utop
            pkgs.ocamlformat
            pkgs.curl
          ];

          shellHook = ''
            echo "aoc-ocaml ready: $(ocaml -vnum), dune $(dune --version)"
          '';
        };
      }
    );
}
