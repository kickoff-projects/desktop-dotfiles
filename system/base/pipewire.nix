# NixOS module.
# PipeWire audio with ALSA and PulseAudio support, and rtkit.
# common/system.nix and hosts/server import this module.
{pkgs, lib, ...}:

{
  # rtkit (optional, recommended) allows Pipewire to use the realtime scheduler for increased performance.
  security.rtkit.enable = true;
  services.pipewire = {
    # if not already enabled
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    # If you want to use JACK applications, uncomment the following
    #jack.enable = true;
  };
}
