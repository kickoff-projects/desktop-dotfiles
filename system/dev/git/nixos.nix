# NixOS module.
# git for every machine. common/system.nix and hosts/server import this module.
# git/home.nix sets the git identity and installs gh.
{ ... }:

{
  programs.git.enable = true;
}
