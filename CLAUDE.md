# Rules for this repo

Read this file before you change anything in this repo. README.md explains the
layout for humans. This file tells an agent where each change goes. Inside this
repo, this file wins over `~/.claude/CLAUDE.md` where the two differ.

## Layers

Layers only import modules and set machine values. They never define a program.

- `flake.nix`: inputs, the `homeFor` helper, one `nixosConfigurations` entry per
  host. No packages, no program settings. The `modules` list of a host may hold
  modules from flake inputs or nixpkgs, such as nixos-hardware profiles and
  `iso-image.nix`.
- `common/system.nix`: NixOS modules for desktop and laptop, plus `nix.settings` and
  `stateVersion`.
- `common/home.nix`: home-manager modules for every account on desktop and laptop,
  plus `stateVersion`, the host-name check and the `.config` layer merge.
- `hosts/<host>/configuration.nix`: NixOS modules for this machine only,
  `hardware.nix` and `networking.hostName`.
- `hosts/<host>/home.nix` (optional): home-manager modules for this machine only.
  `homeFor` imports it when the file exists.
- `hosts/<host>/setup.nix` (optional): replaces `common/home.nix` for this machine.
  `homeFor` uses it when the file exists. Only the server has one.
- `hosts/<host>/.config/`: dotfiles that differ on this machine, such as monitors,
  waybar modules and foot size.
- `users/<user>/home.nix`: home-manager modules for this account on every host, plus
  palette overrides with `lib.mkForce`.
- `users/<user>/.config/`: dotfiles that differ for this account.
- `common/.claude/` and `users/<user>/.claude/`: claude-code files.
  `system/dev/claude-code.nix` links them into `~/.claude`. They are a dotfile
  layer, like `.config`. There is no host layer.
- `common/renders/`, `common/palettes/`, `common/config-files.nix` and
  `common/claude-files.nix`: shared Nix helpers and data. They are not modules
  and not layers. Never move them into `system/`.
- `common/themes/<theme>/`: a stored theme that an account can turn on. Its
  `home.nix` is a home-manager module that links the `.config` next to it with
  `lib.mkForce`. Only a `users/<user>/home.nix` may import it.
- `hosts/server/`: imports single modules from `system/`. It takes nothing from
  `common/system.nix` or `common/home.nix`, so its `configuration.nix` repeats
  `nix.settings` and `stateVersion`.
- `hosts/live-usb/`: a bare rescue image with no home-manager. It may import
  modules from `system/`, but it never imports `common/system.nix` or
  `common/home.nix`. It may read shared data files in `common/`, such as
  palettes and render templates. Add a program there only when the image
  needs it for rescue work. It is the only host without home-manager. Its
  dotfiles go to `/etc` through `system/live-usb/live-usb-dotfiles.nix`. That
  module is the only `system/` module that reads files from a host `.config`.

## Modules in system/

Every program is a module in `system/`. Sort modules by what the program does, not
by module kind. A new category needs permission.

- `base/`: boot, locale, fonts, networking, audio, user accounts, unfree, core tools.
- `desktop/`: hyprland, sway, waybar, rofi, wallpaper, lockscreen, screenshot,
  cursor, GTK and Qt theme, media keys.
- `terminal/`: zsh, foot, terminator, kakoune, vim, btop, fastfetch, CLI tool groups.
- `dev/`: git, direnv, qemu, claude-code, language toolchains.
- `apps/`: graphical applications: file managers, browsers, office, CAD, media,
  chat, image tools.
- `games/`: steam, gamemode, game launchers.
- `hardware/`: drivers and device services.
- `security/`: firewall, VPN, sshd, certificates, automount.
- `live-usb/`: modules that only the live-usb image imports: rescue tools, and
  the `/etc` copies of its dotfiles.

Module kind:

- A program with one side is one file, `system/<category>/<name>.nix`. Its first
  comment line is `# NixOS module.` or `# home-manager module.`
- A program with both sides is a folder: `system/<category>/<name>/nixos.nix` and
  `system/<category>/<name>/home.nix`.
- Import `system/` NixOS modules only from `configuration.nix` or `common/system.nix`. Import
  home-manager modules only from a `home.nix` or `setup.nix`. A wrong import fails
  the build.
- A program with config or a theme gets its own module. Packages with no config
  share one module per purpose, for example `terminal/cli-tools.nix`.
- A module that generates a themed file sets it with `lib.mkDefault`. A layer picks
  another palette with `lib.mkForce`, or replaces the file with a real file in its
  `.config`.

## Where a change goes

1. Find who needs it: every host, one host, every account or one account. That
   picks the layer.
2. Find the module of that program in `system/` and change it there. If no module
   exists, ask before you create one.
3. Import the module in the layer from step 1. Optional modules of a host stay as
   commented import lines.
4. Dotfiles stay in the `.config` and `.claude` layers, never in `system/`. An override goes at the
   same relative path as the `common/.config` file it replaces. Never edit the
   common file to suit one host or one account.
5. The server runs sway. Hyprland-only modules and files never reach it.
6. Old variants go in a `versions/` folder next to the file. Notes go in `docs/` for
   the whole repo, or in `hosts/<host>/docs/` for one host. `common/config-files.nix`
   does not link `versions/` folders or `.md` files. A live config never points
   into `versions/`. To use an old variant, move it out of `versions/`.
7. `hosts/server/.config/waybar/config.jsonc` is a sway copy of
   `hosts/desktop/.config/waybar/config.jsonc`. After a change to the desktop
   waybar, ask the user if the server needs the same change.

## Built-in options first

- Always use the program's own NixOS or home-manager option when one exists:
  `programs.<name>.*`, `services.<name>.*`, `settings`, `extraConfig`.
- A workaround is a patch, `overrideAttrs`, `substituteInPlace`, `sed`, `awk`, a
  wrapper script or an activation script. Before you write one, tell the user which
  built-in option you checked and why it is not adequate. Also tell the user which
  part of the request the built-in option cannot do. Then wait for an answer.

## Comments

- Each module starts with its kind line. Then one or two lines say what it does and
  which layers import it.
- Comments are brief and describe only the current state of the machine. No
  history, no "used to be", no reasons tied to an earlier version.
- Put each comment on its own line, above the code that it describes. Never put
  a comment at the end of a code line.
- Write comments in ASD-STE-100 Simplified Technical English: approved words
  with one meaning, short sentences (20 words max), active voice, one idea per
  sentence.
- Never write `shortcut:` comments.
- The rules above apply to comments that an agent wrote. A comment that does
  not follow STE is human-written.
- Never change a human-written comment without the user's permission. If you
  are not sure that a comment is machine-written, ask before you change it.
- When a file changes, its machine-written comments may change to match. If a
  change replaces the code under a human-written comment, ask if the comment
  must change.
- A clearly machine-written comment may be fixed in any file when it is stale
  or wrong.

## Ask before you do these

- Create a file, a folder or a `system/` category.
- Add or change a flake input, `flake.lock` or the nixpkgs channel.
- Edit `hardware.nix`, `stateVersion`, user accounts, groups, firewall, sshd or
  certificates.
- Change a host or an account that the request does not name.
- Delete any file, including files in `versions/`.
- Move or rename a file that these rules do not name. Such a file stays where
  it is.
- Commit, push, or run `nixos-rebuild switch` or `home-manager switch`.

## Changes viewed badly

- A program defined in a layer file instead of in a module in `system/`.
- A change in `common/` when only one host or one account needs it.
- `lib.mkForce` where a `.config` layer file does the job.
- A workaround where a built-in option exists, or a workaround written without the
  user's agreement.
- Edits outside the request. A clearly machine-written comment is the only
  exception, see `## Comments`.
- Scratch test rigs. Read the real source and state the finding.
- Comments that tell the history of a change.

## Checks

After a change, build every host and every account that the change reaches. Do not
switch.

    nix flake check
    nix build .#nixosConfigurations.<host>.config.system.build.toplevel
    nix build '.#homeConfigurations."<user>@<host>".activationPackage'

New files are invisible to the flake until `git add` stages them.
