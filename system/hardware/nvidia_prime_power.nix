# NixOS module.
# nvidia power management in PRIME offload mode. hosts/laptop imports this module.
{ lib, ... }:

# The lenovo-legion-16ithg6 module of nixos-hardware sets the driver and PRIME
# offload. flake.nix imports it. finegrained needs prime.offload, so the
# desktop does not import this module.
{
  hardware.nvidia = {
    # RTD3: the dGPU goes to D3cold when no program uses it. A program that
    # uses the device, also a plain "nvidia-smi", keeps the dGPU awake.
    powerManagement.finegrained = true;

    # Keeps the VRAM contents through suspend and resume. Without it, resume
    # gives a black screen or a lost GL context. Suspend takes longer.
    powerManagement.enable = true;

    # nvidia-powerd moves the power budget between the CPU and the dGPU.
    # Run "systemctl status nvidia-powerd" after a rebuild.
    dynamicBoost.enable = true;

    # Adds the boot entry "battery-saver". That entry removes the dGPU, so no
    # program can wake it. The default entry does not change.
    primeBatterySaverSpecialisation = true;
  };

  # The battery-saver entry blacklists nvidia but keeps dynamicBoost on, so
  # nvidia-powerd fails there. This line turns it off in that entry only.
  specialisation.battery-saver.configuration.hardware.nvidia.dynamicBoost.enable =
    lib.mkForce false;
}
