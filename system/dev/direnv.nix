# home-manager module.
# direnv with nix-direnv. common/home.nix and hosts/server/setup.nix import
# this module.
{ ... }:

{
  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
  };
}
