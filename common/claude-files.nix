{ lib }:

# This is the home directory twin of config-files.nix. It turns every regular
# file under a layer's .claude directory into one home.file entry. Each key is
# ".claude/" plus the path of the file relative to that directory. Example:
# users/<name>/.claude/themes/neon-theme.json becomes the home.file key
# ".claude/themes/neon-theme.json". Nix links it from the store to
# ~/.claude/themes/neon-theme.json.
#
# This uses home.file, not xdg.configFile, because claude-code reads
# ~/.claude. That path is outside XDG, so config-files.nix cannot reach it.
# The keys are per file for the same reason as in config-files.nix.
# claude-code also writes its own state into ~/.claude. That state is
# settings.json, history.jsonl, projects/ and sessions/. It needs a normal
# writable directory with one symlink per file.
#
# This function drops any file named settings.json from the result. Claude
# writes settings.json itself on every /config change, /model change and
# theme change. A read-only store symlink would make those writes fail
# without a message. system/dev/claude-code.nix seeds ~/.claude/settings.json through
# a separate activation copy instead, so claude-code keeps a plain
# writable file. See the README. That copy reads the common layer only, so
# settings.json is the one file a users/<name>/.claude layer cannot
# override.
#
# A missing layer gives {}. This is the same test as in config-files.nix.
dir:
if !(builtins.pathExists dir) then {} else
lib.listToAttrs (map
  (path: lib.nameValuePair
    ".claude/${lib.removePrefix "${toString dir}/" (toString path)}"
    { source = path; })
  (builtins.filter
    (path: baseNameOf (toString path) != "settings.json")
    (lib.filesystem.listFilesRecursive dir)))
