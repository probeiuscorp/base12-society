{ pkgs ? import <nixpkgs> {} }:
# Taken from https://wiki.nixos.org/wiki/Development_environment_with_nix-shell
pkgs.callPackage (
  {
    mkShell,
    purescript,
  }:
  mkShell {
    strictDeps = true;
    depsBuildBuild = [
      
    ];
    nativeBuildInputs = [
      purescript
    ];
    buildInputs = [
      
    ];
    shellHook = ''
      PATH="$(pwd)/node_modules/.bin/:$PATH"
    '';
  }
) {}
