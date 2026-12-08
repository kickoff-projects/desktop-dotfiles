# NixOS module.
# fastfetch and nerdfetch. Every interactive zsh starts with fastfetch.
# common/system.nix and hosts/live-usb import this module.
{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    fastfetch
    nerdfetch
  ];

  programs.zsh.interactiveShellInit = ''
    fastfetch
  '';
}
