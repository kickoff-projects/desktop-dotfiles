# home-manager module.
# vim and neovim. users/nansus/home.nix imports this module.
{ pkgs, ... }:

{
  home.packages = with pkgs; [
    vim
    neovim
  ];
}
