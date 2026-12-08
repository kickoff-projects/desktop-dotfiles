{ ... }:

# The server account. It takes hosts/server/setup.nix and the modules below.
{
  imports = [
    ../../system/terminal/cli-tools.nix
    ../../system/dev/uv.nix
    ../../system/dev/claude-code.nix
    ../../system/apps/feh.nix
  ];
}
