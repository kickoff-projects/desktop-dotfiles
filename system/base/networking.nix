# NixOS module.
# NetworkManager, without the wait-online service at boot. A pre-switch check
# stops a switch to the configuration of another machine.
# common/system.nix, hosts/server and hosts/live-usb import this module.
{ config, ... }:

{
  # Enable networkmanager
  networking.networkmanager.enable = true;

  # Disable wait process
  systemd.services.NetworkManager-wait-online.enable = false;

  # switch-to-configuration runs this check before it installs the boot loader.
  system.preSwitchChecks.hostName = ''
    actual=$(cat /etc/hostname)
    if [ "$actual" != "${config.networking.hostName}" ]; then
      echo "This configuration is for ${config.networking.hostName}, but this machine is $actual." >&2
      exit 1
    fi
  '';
}
