# NixOS module.
# NetworkManager, without the wait-online service at boot.
# common/system.nix, hosts/server and hosts/live-usb import this module.
{...}:

{
  # Enable networkmanager
  networking.networkmanager.enable = true;

  # Disable wait process
  systemd.services.NetworkManager-wait-online.enable = false;

}
