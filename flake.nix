{
  description = "Nix flake for git-xet (prebuilt Linux x86_64)";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    let
      overlay = final: prev: {
        git-xet = final.callPackage ./package.nix {};
      };
    in
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs {
          inherit system;
          overlays = [ overlay ];
        };
      in
      {
        packages = {
          default = pkgs.git-xet;
          git-xet = pkgs.git-xet;
        };

        apps = {
          default = {
            type = "app";
            program = "${pkgs.git-xet}/bin/git-xet";
          };
          git-xet = {
            type = "app";
            program = "${pkgs.git-xet}/bin/git-xet";
          };
        };

        devShells.default = pkgs.mkShell {
          buildInputs = with pkgs; [
            nixpkgs-fmt
          ];
        };
      }) // {
        overlays.default = overlay;
      };
}
