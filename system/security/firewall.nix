# NixOS module.
# The firewall, with tailscale0 as a trusted interface.
# common/system.nix and hosts/server import this module.
{ ... }:

{
  # Firewall
  networking.firewall = {
     enable = true;
     trustedInterfaces = [
        "tailscale0"
     ];
  };	
}
