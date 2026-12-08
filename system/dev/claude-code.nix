# home-manager module.
# claude-code and its ~/.claude files. Every users/<name>/home.nix imports
# this module.
{ config, lib, pkgs, ... }:

let
  claudeFilesOf = import ../../common/claude-files.nix { inherit lib; };
in
{
  home.packages = [ pkgs.claude-code ];

  # Nix links common/.claude into the ~/.claude directory of every account,
  # and users/<name>/.claude replaces files in it. The common layer holds
  # CLAUDE.md and the themes. There is no host layer, because nothing here
  # belongs to one machine.
  #
  # settings.json is not part of that symlink tree; claudeFilesOf drops it.
  # Claude rewrites this file itself on every /config change, /model
  # change and theme change, and a read-only store symlink would make
  # those writes fail without a message. The activation script below
  # copies common/.claude/settings.json to ~/.claude/settings.json once,
  # only when that file does not exist yet. After that first copy,
  # claude-code owns the live file, so /model, /config and theme picks
  # made from the CLI persist across later rebuilds. Editing
  # common/.claude/settings.json after the first copy on a machine has no
  # effect there until the live file is deleted.
  home.file =
       claudeFilesOf ../../common/.claude
    // claudeFilesOf (../../users + "/${config.home.username}/.claude");

  home.activation.claudeSettings =
    lib.hm.dag.entryAfter [ "writeBoundary" ] ''
      if [ ! -f "$HOME/.claude/settings.json" ]; then
        run install -D -m644 ${../../common/.claude/settings.json} "$HOME/.claude/settings.json"
      fi
    '';
}
