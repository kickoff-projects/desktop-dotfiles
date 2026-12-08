# NixOS module.
# The server account. hosts/server imports this module.
# Set a password with 'passwd'.
{ pkgs, ... }:

{
  users.groups.server = {};
  users.users.server = {
     isNormalUser = true;
     group = "server";
     description = "server";
     shell = pkgs.zsh;
     extraGroups = [
	# Sudo for server
	"wheel"
	# Ability to change internet connections
	"networkmanager"
	# Change display settings
	"video"
	"lp"
	"input"
	"audio"
   ];
  };
}
