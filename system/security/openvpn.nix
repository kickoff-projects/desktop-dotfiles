# NixOS module.
# The OpenVPN client. common/system.nix and hosts/server import this module.
{ pkgs, ... }:

{
  environment.systemPackages = [ pkgs.openvpn ];
  # update-resolv-conf in /etc/openvpn sets the DNS servers of the tunnel.
  environment.etc.openvpn.source = "${pkgs.update-resolv-conf}/libexec/openvpn";
}
