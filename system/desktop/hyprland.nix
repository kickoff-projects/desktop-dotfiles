# NixOS module.
# The hyprland compositor. common/system.nix imports this module.
{pkgs, ... }:

{
  programs.hyprland = {
     enable = true;
     xwayland.enable = true;
  };
}
