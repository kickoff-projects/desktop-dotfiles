# home-manager module.
# Network test tools. common/home.nix and hosts/server/setup.nix import this
# module.
{ pkgs, ... }:

{
  home.packages = with pkgs; [
    librespeed-cli
    net-tools
  ];
}
