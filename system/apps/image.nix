# NixOS module.
# gimp for photo edits and swayimg as the image viewer.
# common/system.nix and hosts/server import this module.
{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    gimp
    swayimg
  ];
}
