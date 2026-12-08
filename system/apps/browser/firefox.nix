# NixOS module.
# Firefox for every machine. common/system.nix and hosts/server import this module.
{ pkgs, lib,  ... }:

{

  programs.firefox.enable = true;

}

