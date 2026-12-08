# NixOS module.
# The rofi launcher. common/system.nix and hosts/server import this module.
# rofi/home.nix writes its theme.
{ pkgs, ... }:

{
  environment.systemPackages = [ pkgs.rofi ];
}
