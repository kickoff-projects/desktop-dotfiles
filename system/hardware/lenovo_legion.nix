# NixOS module.
# The legion_laptop kernel module and the lenovo-legion control tool.
# hosts/laptop imports this module.
{ config, pkgs, inputs, ... }:

let
  # The control tool comes from nixpkgs-stable, because the package in
  # nixos-unstable fails its Python metadata check.
  # TODO: Use pkgs.lenovo-legion from nixos-unstable immediately after the
  # nixpkgs fix arrives. Then delete this let block and the inputs argument.
  pkgs-stable = import inputs.nixpkgs-stable {
    inherit (pkgs.stdenv.hostPlatform) system;
  };
in
{
  # legion_laptop controls the fan curves, the Fn+Q power profile, the
  # keyboard backlight and the battery conservation mode. It is external to
  # the kernel tree, so a kernel change can break its build. Then comment out
  # the import in hosts/laptop. Do not pin the kernel.
  # Run "dmesg | grep -i legion" on the first boot after a change.
  boot.extraModulePackages = [ config.boot.kernelPackages.lenovo-legion-module ];
  boot.kernelModules = [ "legion_laptop" ];
  environment.systemPackages = [ pkgs-stable.lenovo-legion ];
}
