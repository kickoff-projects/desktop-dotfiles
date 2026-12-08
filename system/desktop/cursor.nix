# NixOS module.
# The rose-pine hyprcursor theme, for every account. common/system.nix
# imports this module.
{ pkgs, inputs, ... }:

{
  environment.systemPackages = [
    inputs.rose-pine-hyprcursor.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];
}
