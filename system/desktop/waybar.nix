# NixOS module.
# The waybar status bar. common/system.nix and hosts/server import this
# module. Each host keeps its own .config/waybar/config.jsonc.
{ pkgs, ... }:

{
  environment.systemPackages = [ pkgs.waybar ];
}
