# NixOS module.
# The Tailscale daemon. common/system.nix and hosts/server import this module.
{ pkgs, ... }:

{

  # Run "tailscale up" one time on each machine to join the network.
  services.tailscale.enable = true;

}
