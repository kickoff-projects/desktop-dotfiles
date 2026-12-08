# home-manager module.
# The git identity, gh and the GitHub https login through the gh token.
# common/home.nix and hosts/server/setup.nix import this module.
{ ... }:

{
  programs.git = {
    enable = true;
    settings.user.name = "ViliLuosujarvi";
    settings.user.email = "vili.luosujarvi@edu.lapinamk.fi";
  };

  # gitCredentialHelper is on by default. It sets gh as the git credential
  # helper for https://github.com and https://gist.github.com.
  programs.gh = {
    enable = true;
    settings.git_protocol = "https";
  };
}
