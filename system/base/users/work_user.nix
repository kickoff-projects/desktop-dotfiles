# NixOS module.
# The nansus-work account and its group. common/system.nix imports this module.
{ pkgs, ... }:

{
  # Separate account for work so the work session can be
  # picked from gdm after closing hyprland, no rebuild
  # needed to swap between leisure and work.

  # Define the primary group for the work user
  users.groups.nansus-work = {};

  # Define the work account. Don't forget to set a password with 'passwd'.
  users.users.nansus-work = {
     isNormalUser = true;
     group = "nansus-work";
     description = "NanSuS-Work";

     # each account module sets its own shell,
     # so this account needs it spelled out here
     shell = pkgs.zsh;

     extraGroups = [
	# Sudo for nansus-work
	"wheel"
	# ability to change internet connections
	"networkmanager"
	# change display settings
	"video"
	# ability to use virtual machines
	"vboxusers"
	# -"-
	"libvirtd"
	"lp"
	"input"
	"audio"
   ];
  };
}
