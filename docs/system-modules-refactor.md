# The system/ module refactor

This note explains the decisions behind `CLAUDE.md`. Read it once, then use `CLAUDE.md`
as the rule set. Where this note and `CLAUDE.md` differ, `CLAUDE.md` wins.

The base commit is `a0198e4`. All changes below are staged with `git add -A`. They are
not committed.

## The main rule

Every program is a module in `system/`. Layer files (`common/`, `hosts/`, `users/`) only
import modules and set machine values. A layer file never defines a program.

The user decided these points:

1. Sort modules by what the program does, not by module kind. The categories are
   `base/`, `desktop/`, `terminal/`, `dev/`, `apps/`, `games/`, `hardware/` and
   `security/`. `system/app/` became `system/apps/`.
2. A program with a NixOS side and a home-manager side is a folder with `nixos.nix` and
   `home.nix`, for example `system/dev/git/`. A program with one side is one file. Its
   first line is `# NixOS module.` or `# home-manager module.`
3. Packages with no config share one module per purpose, for example
   `terminal/cli-tools.nix`. A program with config or a theme gets its own module.
4. `uv` and `python3` are separate modules (`dev/uv.nix`, `dev/python.nix`). The user
   does not want `python3` or the Proton VPN GUI for `nansus`.
5. Built-in NixOS or home-manager options always come first. A workaround (patch,
   `sed`, `awk`, wrapper, activation script) needs the user's agreement first.
6. Comments are brief and describe only the current state. Never write `shortcut:`
   comments.

## Why NixOS modules and home-manager modules stay apart

Home-manager runs standalone through `homeFor` in `flake.nix`. It does not run inside
NixOS. So `common/home.nix` cannot import a NixOS module, and `common/system.nix`
cannot import a home-manager module. A wrong import fails at build time. The kind line
at the top of each module tells you where it can go.

## How the server differs

The server takes nothing from `common/system.nix` or `common/home.nix`.

- `hosts/server/configuration.nix` imports single NixOS modules from `system/`. It
  repeats the setup lines `nix.settings` and `system.stateVersion`.
- `hosts/server/setup.nix` is a modified copy of `common/home.nix`. `homeFor` uses
  `hosts/<host>/setup.nix` in place of `common/home.nix` when that file exists. The
  server copy leaves out spotify and freecad, and keeps discord, libreoffice, dolphin,
  zen and qemu.

The user chose a copy over a shared file. The host-name check and the layer merge
therefore exist in two places: `common/home.nix` and `hosts/server/setup.nix`. Keep them
the same.

`homeFor` also imports an optional `hosts/<host>/home.nix` for home-manager modules of
one machine. No host has one yet.

## Accounts

- `common/home.nix` serves both accounts on desktop and laptop.
- `users/<user>/home.nix` imports the modules of one account on every host:
  - `nansus`: prismlauncher, cli-tools, vim, uv, claude-code, openconnect, feh.
  - `nansus-work`: cli-tools, rust, uv, python, claude-code, openconnect, the Proton VPN
    GUI.
- The live-usb image has no home-manager. It never imports `common/system.nix` or
  `common/home.nix`. It imports `live-usb/tools.nix`, `live-usb/live-usb-dotfiles.nix`,
  `base/networking.nix`, `terminal/kakoune/nixos.nix`, `terminal/foot/nixos.nix`,
  `terminal/zsh.nix`, `terminal/fastfetch.nix` and `security/proton-vpn/nixos.nix`.
  `live-usb-dotfiles.nix` writes its red foot and kakoune theme and its fastfetch
  config to `/etc`.

## Decisions from the 2026-11-21 audit

The user decided not to fix two findings of that audit:

- The live-usb root password stays empty (`hosts/live-usb/configuration.nix`).
- Finding 2, the nansus-work account on the server, was not fixed.

## Themed files

The theme modules generate `kak/colors/account.kak`, `foot/colors.ini`,
`rofi/account.rasi` and `kdeglobals` with `lib.mkDefault`:

- `terminal/kakoune/home.nix`
- `terminal/foot/home.nix`
- `desktop/rofi/home.nix`
- `apps/dolphin.nix`

An account replaces the theme with `lib.mkForce`. A real file at the same path in a
`.config` layer also replaces it. The layer merge (`//`) stays in `common/home.nix` and
`hosts/server/setup.nix`.

## Files that moved

- Notes: `docs/` holds the repo-wide notes. `hosts/<host>/docs/` holds the notes of one
  host.
- `common/config-files.nix` does not link files inside a `versions/` folder or `.md`
  files.
- The zsh theme exists only in `common/.config/oh-my-zsh/custom/themes/zsh_theme`. I
  deleted `system/base/shells/oh-my-zsh/` and `users/nansus-work/zsh_theme-rainbow-variant`.

## What changed in the built result

I compared each target with the baseline. These are all the differences:

- desktop, laptop and server (NixOS): the package lists are the same. Only the zsh
  `promptInit` changed: it now sources one theme path.
- live-usb: it gains `gnome-keyring` and `proton-vpn-cli`. `networking.nix` turns off
  `NetworkManager-wait-online`, and the Proton module adds a `gdm-password` PAM entry. I
  compared live-usb on packages only, not on settings.
- Every home configuration: `gh` is not in the home package list. It stays installed
  system-wide through `dev/git/nixos.nix`.
- `nansus-work`: gains `net-tools` and `unzip`.
- `nansus@server`: loses `freecad` and `spotify`.
- Every account: `versions/` files and `.md` files are not linked into `~/.config`.
  `pastel-rainbow-theme.md` is not linked into `~/.claude`.
- Some linked files changed only in their comments: `Animations.lua`, `kakrc` and the
  server `foot.ini`.

Status of the checks: `nix flake check` passed. `nix build` of all four host toplevels
and all five home activation packages passed with exit code 0 and gave 9 outputs.
Nothing was switched.
