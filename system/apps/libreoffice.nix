# home-manager module.
# LibreOffice with the Qt interface. common/home.nix and
# hosts/server/setup.nix import this module.
{ pkgs, ... }:

{
  home.packages = [ pkgs.libreoffice-qt ];
}
