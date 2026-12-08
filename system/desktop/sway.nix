# NixOS module.
# The sway compositor and the tools of its screenshot binds: grim, slurp,
# jq and wl-clipboard. hosts/server imports this module.
{ pkgs, ... }:

{
  programs.sway.enable = true;

  environment.systemPackages = with pkgs; [
    grim
    slurp
    jq
    wl-clipboard
  ];
}
