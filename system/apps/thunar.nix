# NixOS module.
# The Thunar file manager.
# common/system.nix and hosts/server import this module.
{pkgs, ...}:

{
  # Enable Thunar file manager
  programs.thunar.enable = true;

}
