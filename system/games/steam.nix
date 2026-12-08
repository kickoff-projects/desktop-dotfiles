# NixOS module.
# Steam with its firewall ports and 32-bit graphics.
# common/system.nix imports this module.
{ pkgs, ... }:

{
  #environment.systemPackages = with pkgs; [ steam mangohud protonup-qt lutris bottles heroic ];

  programs = {
       steam = {
          enable = true;
	  # Open ports in the firewall for Steam Remote Play
  	  remotePlay.openFirewall = true;
	  # Open ports in the firewall for Source Dedicated Server
  	  dedicatedServer.openFirewall = true;
	  # Open ports in the firewall for Steam Local Network Game Transfers
  	  localNetworkGameTransfers.openFirewall = true;
       }; 
   };

  # Additional 32bit graphics driver
  hardware.graphics.enable32Bit = true;

}
