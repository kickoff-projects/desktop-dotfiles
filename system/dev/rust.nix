# home-manager module.
# The Rust toolchain. users/nansus-work/home.nix imports this module.
{ pkgs, ... }:

{
  home.packages = with pkgs; [
    rustc
    cargo
    rust-analyzer
    clippy
    rustfmt
  ];
}
