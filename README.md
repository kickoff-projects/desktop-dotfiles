Personal NixOS flake for four machines: a desktop, a laptop, a headless server, and a live USB
image. Rebuilt and rsynced by hand — no install scripts.

( Heavy lift and inspiration from JaKooLit's setup, in limited amount. Gskartwii has given a lot
of good advice getting things working — big mcthankies from mcspankies. )

## Layout

Three layers, one more than a single-machine setup needs, since there are four machines here:

- `common/` — what desktop and laptop share: the NixOS module list (`common/system.nix`), the
  home-manager base (`common/home.nix`), and the default (rainbow) dotfiles under
  `common/.config`, which every host links.
- `hosts/<name>/` — one machine. `configuration.nix` + `hardware.nix`, plus a `.config` with
  only what's genuinely different on that box (monitor layout, waybar's module list, a palette
  override), and notes under `docs/`. The directory name is the `nixosConfigurations`
  attribute and the home-manager suffix, e.g. `hosts/laptop` builds `.#laptop` and
  `nansus@laptop`. The server takes nothing from `common/system.nix` or `common/home.nix`: its
  `configuration.nix` and `setup.nix` import single modules from `system/`.
- `users/<name>/` — one account's home-manager module and, if it switches the theme, its own
  `.config` override.

A file under `hosts/<host>/.config/foo` or `users/<name>/.config/foo` replaces the file of the
same path from `common/.config/foo`. `common/config-files.nix` does the merging; `common/home.nix`
(`hosts/server/setup.nix` on the server) is where the three layers get combined for a given
account.

**Color schemes are per account, not per machine.** `nansus` is rainbow on every host it logs
into — desktop and laptop. The `server` account is red, except its shell prompt, zen and
claude-code. `nansus-work` is rainbow too, except its kakoune, which
is a black/neon variant (`common/palettes/neon_rainbow/kak.nix`) — that is the one surface the
work account overrides.

Every themed surface works off the same idea — the shared config always references a fixed
filename (`colors.css`, `account.kak`, `account.theme`, ...), and whichever layer provides that
filename wins — but two different mechanisms provide it:

- **waybar, hyprland borders, btop, rofi**: a plain file per theme (`colors.css`,
  `account.theme`, `account.rasi`, `palette.conf`). To add a scheme here, write that same set of
  fixed-name files in a new layer.
- **kakoune and foot**: generated from `common/palettes/`. Both are already 16-slot color
  tables (kakoune's is a base16 scheme; foot's is a terminal palette), so a new theme is
  a new file of sixteen-ish hex values under `common/palettes/<theme>/`, not a hand-copied file —
  `common/renders/render-kak.nix` and `render-foot-colors.nix` hold the shared template. A layer
  overrides either by setting `xdg.configFile."kak/colors/account.kak".text` (or
  `"foot/colors.ini".text`) with `lib.mkForce`, the way `users/nansus-work/home.nix` does.

**Every program is a module under `system/`**, sorted by what it does: `base/`, `desktop/`,
`terminal/`, `dev/`, `apps/`, `games/`, `hardware/`, `security/`. A program with both a NixOS
side and a home-manager side is a folder with `nixos.nix` and `home.nix`. The layers only
import modules: `common/system.nix` and `common/home.nix` for desktop and laptop, a host's own
files for one machine, and `users/<name>/home.nix` for one account on every host
(`prismlauncher`, `vim`, the Rust toolchain). `CLAUDE.md` holds the full placement rules.

Repo-wide notes live in `docs/`. `common/config-files.nix` links neither `versions/` folders nor
`.md` files into `~/.config`.

**claude-code's config is a fourth surface, under `~/.claude` rather than `~/.config`.**
`common/claude-files.nix` is the same per-file symlink trick as `config-files.nix` but aimed at
`home.file`, with two layers instead of three: `common/.claude` for everything shared —
`CLAUDE.md` and `themes/neon-theme.json` — and `users/<name>/.claude` on top of it for anything
one account wants differently.

`~/.claude/settings.json` is not part of that symlink tree; `claudeFilesOf` drops it. Claude
rewrites this file itself on every `/config`, `/model` or theme change, so a read-only store
symlink would make those silently fail. An activation script in `system/dev/claude-code.nix` copies
`common/.claude/settings.json` to `~/.claude/settings.json` once, only if that file is not
already there. After that first copy, claude-code owns the live file, so `/model`, `/config`
and theme picks made from the CLI persist across later rebuilds. Editing
`common/.claude/settings.json` after the first copy on a machine has no effect there until the
live file is deleted.

**The server runs sway, not hyprland** — see `hosts/server/.config/sway/`. Everything
hyprland-specific (blur, shadows, animations, `hyprctl`) simply doesn't exist there. The server
is red. Its sway, waybar, rofi, btop and swayimg colors are plain files in `hosts/server/.config/`.
Its foot, kakoune and dolphin colors come from `common/palettes/red/`, and
`users/server/home.nix` sets them, together with the lsd colors. Its text consoles and login screen
use the same red foot palette, through `hosts/server/configuration.nix`. The live USB uses the red
foot and kakoune palettes too.

## Rebuilding

```sh
sudo nixos-rebuild switch --flake ~/desktop-dotfiles#<desktop|laptop|server>
home-manager switch --flake ~/desktop-dotfiles#<nansus|nansus-work>@<host>
```

(the `nrs`/`hms` functions from `system/terminal/zsh.nix` do the same, taking the host as an
argument — either `<host>` or `<user>@<host>`. A wrong host is stopped: a pre-switch check in
`system/base/networking.nix` refuses a NixOS configuration made for another machine, and
`checkHostName` in `common/home.nix` does the same for home-manager.)

live-usb builds straight from `nix build .#nixosConfigurations.live-usb.config.system.build.isoImage`.
