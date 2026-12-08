# home-manager module.
# FreeCAD for every account on desktop and laptop. common/home.nix imports this module.
{ pkgs, inputs, ... }:

let
  # FreeCAD comes from nixpkgs-stable.
  pkgs-stable = import inputs.nixpkgs-stable {
    inherit (pkgs.stdenv.hostPlatform) system;
  };
in
{
  home.packages = [ pkgs-stable.freecad ];
}
