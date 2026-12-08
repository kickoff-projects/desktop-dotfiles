# NixOS module.
# Feral GameMode. common/system.nix imports this module.
{ pkgs, ... }:

{
  # Hyprland's eyecandy toggle is SUPER+G only
  # (~/.config/hypr/scripts/gamemode.sh); this does not hook into it.
  programs.gamemode.enable = true;
}
