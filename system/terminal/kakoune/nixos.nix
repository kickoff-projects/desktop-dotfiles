# NixOS module.
# The kakoune editor.
# common/system.nix, hosts/server and hosts/live-usb import this module.
{ pkgs, lib,  ... }:

{

  # Happy kakoune user since 13/04/2026 :)
  environment.systemPackages = [
    pkgs.kakoune
  ];
}
