# NixOS module.
# The foot terminal. common/system.nix, hosts/server and hosts/live-usb import this module.
{ pkgs, ... }:

{
  # Each host holds its own .config/foot/foot.ini. That file includes the
  # colours from common/renders/render-foot-colors.nix.
  programs.foot = {
    enable = true;
    };
}
