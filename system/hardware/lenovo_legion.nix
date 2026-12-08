# NixOS module.
# The legion_laptop kernel module and the lenovo-legion control tool.
# hosts/laptop imports this module.
{ config, pkgs, ... }:

{
  # legion_laptop controls the fan curves, the Fn+Q power profile, the
  # keyboard backlight and the battery conservation mode. It is external to
  # the kernel tree, so a kernel change can break its build. Then comment out
  # the import in hosts/laptop. Do not pin the kernel.
  # Run "dmesg | grep -i legion" on the first boot after a change.
  boot.extraModulePackages = [ config.boot.kernelPackages.lenovo-legion-module ];
  boot.kernelModules = [ "legion_laptop" ];
  environment.systemPackages = [ pkgs.lenovo-legion ];
}
