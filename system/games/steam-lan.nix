# NixOS module.
# Opens the Steam ports for Remote Play and game transfers on the LAN.
# hosts/desktop imports this module as a commented line.
{ ... }:

{
  # Remote Play streams a game from this machine to a device on the same LAN.
  # Game transfers copy an installed game to another machine on the LAN.
  programs.steam = {
    remotePlay.openFirewall = true;
    localNetworkGameTransfers.openFirewall = true;
  };
}
