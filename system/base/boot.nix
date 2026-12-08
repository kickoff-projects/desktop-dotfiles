# NixOS module.
# The systemd-boot EFI bootloader.
# common/system.nix and hosts/server import this module.
{...}:

{
  # Efi bootloader
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

}
