# NixOS module.
# The Proton VPN CLI and the gnome-keyring that holds its session.
# common/system.nix, hosts/server and hosts/live-usb import this module.
{ pkgs, ... }:

{
  environment.systemPackages = [
      pkgs.proton-vpn-cli
      #pkgs.proton-vpn
  ];

  # proton-vpn-cli stores its session in the Secret Service keyring.
  # GNOME Keyring provides it and unlocks at GDM login (system/desktop/gnome_lockscreen.nix).
  services.gnome.gnome-keyring.enable = true;
}
