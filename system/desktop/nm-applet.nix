# NixOS module.
# The NetworkManager tray applet. common/system.nix and hosts/server import
# this module.
{ pkgs, ... }:

{
  environment.systemPackages = [ pkgs.networkmanagerapplet ];
}
