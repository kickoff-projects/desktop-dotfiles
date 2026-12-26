# NixOS module.
# The hyprlock package and its PAM service, which checks the password.
# common/system.nix imports this module.
{ ... }:

{
  programs.hyprlock.enable = true;
}
