# NixOS module.
# Core command-line tools for every machine. common/system.nix and
# hosts/server import this module.
{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    wget
    openssl
    pciutils
  ];
}
