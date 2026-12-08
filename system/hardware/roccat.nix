# NixOS module.
# The tools for a Roccat keyboard and mouse.
# hosts/desktop and hosts/laptop import this module as a commented line.
{ pkgs, lib,  ... }:

{

 environment.systemPackages = with pkgs; [
   roccat-tools
 ]; 

}
