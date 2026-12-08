# NixOS module.
# The leisure account. common/system.nix imports this module.
# Set a password with 'passwd'.
{ pkgs, ... }:

{
  users.groups.nansus = {};

  users.users.nansus = {
     isNormalUser = true;
     group = "nansus";
     description = "nansus";
     shell = pkgs.zsh;
     extraGroups = [
	# Sudo for nansus
	"wheel"
	# ability to change internet connections
	"networkmanager"
	# change display settings
	"video"
	"lp"
	"input"
	"audio"
   ];
  };
}
