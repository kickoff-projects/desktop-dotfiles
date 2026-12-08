# NixOS module.
# Lets every machine build packages with an unfree licence.
# common/system.nix and hosts/server import this module.
{ config, lib, pkgs, ... }:

{
  nixpkgs.config.allowUnfree = true;
}
