# NixOS module.
# Rescue tools for the live image: search, disk and network.
# hosts/live-usb imports this module.
{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    ripgrep
    fd
    tree
    unzip

    parted
    e2fsprogs
    dosfstools

    curl
    inetutils
    nmap
  ];

  programs.htop.enable = true;
}
