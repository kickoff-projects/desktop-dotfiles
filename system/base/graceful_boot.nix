# NixOS module.
# Graceful mode of systemd-boot, for EFI firmware that rejects boot entries.
# hosts/desktop imports this module.
{...}:

{
  # Enable graceful boot if uefi boot causes problems.
  boot.loader.systemd-boot.graceful = true;
}
