# NixOS module.
# The terminator terminal.
# hosts/desktop and hosts/laptop import this module as a commented line.
{ pkgs, ... }:

{

environment.systemPackages = with pkgs; [
  terminator
];

}

