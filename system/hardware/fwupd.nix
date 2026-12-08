# NixOS module.
# Firmware updates through fwupd. hosts/laptop imports this module. fwupd is
# the only route for the Lenovo BIOS updates and EC firmware updates on the
# laptop. The desktop gets its updates from the tools of its motherboard
# vendor.
{ ... }:

{
  services.fwupd.enable = true;
}
