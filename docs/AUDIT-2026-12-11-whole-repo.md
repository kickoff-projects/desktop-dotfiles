# Whole-repo audit, 2026-12-11

Source: the `/ponytail:ponytail-audit` run of 2026-12-11 on the whole repo.

Status: open. Each finding has its own status line. The values are `open`,
`done <commit or date>` and `declined <reason>`. Update the line when you apply
or decline a finding. Delete this file when every finding is closed. Git
history keeps it.

## 0. How to use this report

0.1 Read `CLAUDE.md` in the repo root before you change anything. Inside this
repo it wins over `~/.claude/CLAUDE.md`.

0.2 This report describes commit `d9ce5e9` plus three staged files:

- `common/.config/hypr/scripts/waybar-protonvpn.sh`
- `system/base/fonts.nix`
- `users/nansus/.config/waybar/style.css`

All line numbers refer to that state. Open the file and check the line again
before you edit it.

0.3 The finding numbers match the chat report of 2026-12-11. The user can say
"apply 2.1". Section 5 holds the smaller items that the chat report only
counted (chat item 4.2).

0.4 This report changes nothing. Each finding names the rules of `CLAUDE.md`
"Ask before you do these" that apply to it. Get the user's OK for those rules
before you edit.

0.5 After each change, build every host and account that the change reaches.
Each finding lists them. Section 9 tells how to run Nix in this environment.

0.6 Two user rules from memory apply:

- Never propose `nix.gc` or `configurationLimit`. The user deletes generations
  by hand.
- After a major breaking fix, ask whether other hosts or accounts need the
  same fix.

0.7 `CLAUDE.md` rule 7: after a change to
`hosts/desktop/.config/waybar/config.jsonc`, ask whether
`hosts/server/.config/waybar/config.jsonc` needs the same change.

## 1. What this repo does, and the load

1.1 This repo is a NixOS flake for four machines. A flake is a Nix project with
pinned inputs. home-manager builds the dotfiles of each account. Hosts, with
the flake attribute and the `networking.hostName`:

- `desktop`: `Desktop`. Hyprland.
- `laptop`: `Laptop`. Hyprland. Lenovo Legion 16ITHg6.
- `server`: `NixOS-Server`. sway.
- `live-usb`: `hassus`. A rescue ISO image with no home-manager.

Home targets: `nansus@desktop`, `nansus-work@desktop`, `nansus@laptop`,
`nansus-work@laptop` and `server@server`.

1.2 Dotfiles merge in three layers: `common/.config`, then
`hosts/<host>/.config`, then `users/<user>/.config`. A later layer replaces a
file of the same path. `common/config-files.nix` does not link `versions/`
folders or `.md` files. The server uses `hosts/server/setup.nix`. Its
`serverPrefixes` list (lines 11-20) takes only some common files. The `.claude`
layers go through `common/claude-files.nix`, which skips only `settings.json`.

1.3 Load: one person rebuilds four machines by hand. Three accounts exist.
"Load" here means a held key, a typo in a rebuild command, or a program that
runs in an account.

## 2. Must fix

### 2.1 `nrs` can switch a machine to the system of another host

- **Status:** done 2026-12-13. Option (a): the check is in
  `system/base/networking.nix`. The README sentence changed too.
- **What this is:** `system/terminal/zsh.nix:136-140` defines `nrs`. It runs
  `sudo nixos-rebuild switch` on the flake host that you type.

  ```zsh
  nrs() {
    local t=$1
    if [[ -z $t ]]; then print -u2 "usage: nrs <host|user@host>"; return 1; fi
    sudo nixos-rebuild switch --flake "$HOME/desktop-dotfiles#''${t#*@}"
  }
  ```

- **Problem:** nothing compares the typed host with the machine you are on. On
  the desktop, `nrs laptop` builds the laptop system and switches to it.
  - `switch-to-configuration` installs the boot loader before it activates the
    system. The laptop entry becomes the default boot entry.
  - That entry waits for the laptop root disk
    `/dev/disk/by-uuid/76d96da7-08fc-4bb3-9265-d18099cd3795`. The desktop does
    not have it, so the next boot stops in the initrd. The initrd is the small
    first-stage system that mounts the root disk.
  - Activation also starts the laptop services on the running desktop. It
    writes `Laptop` to `/etc/hostname`.
  - The home side has a guard: `home.activation.checkHostName` in
    `common/home.nix:39-46` and its copy at `hosts/server/setup.nix:51`. The
    NixOS side has none. `git grep preSwitchChecks` finds nothing.
  - `README.md:85-87` says that the `nrs` and `hms` functions leave "no risk of
    rebuilding the wrong machine". That is false for `nrs` today.
- **Evidence in nixpkgs** (source path in section 11):
  - `nixos/modules/system/activation/pre-switch-check.nix` defines
    `system.preSwitchChecks`, an attribute set of shell fragments. Each fragment
    runs in a subshell with `set -e`. A failure prints
    `Pre-switch check '<name>' failed` and stops the switch.
  - The fragments go into a `writeShellApplication` script. So shellcheck
    checks them when the system builds.
  - `pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs:1829-1845` runs the
    checks first, then installs the boot loader. The checks run for every
    action: `switch`, `boot`, `test`, `dry-activate` and `check`.
  - The environment variable `NIXOS_NO_CHECK=1` skips the checks.
- **Fix:** use the built-in option. Put this text in one module:

  ```nix
    # The switch stops when this configuration is for another machine.
    # switch-to-configuration runs this check before it installs the boot loader.
    system.preSwitchChecks.hostName = ''
      actual=$(cat /etc/hostname)
      if [ "$actual" != "${config.networking.hostName}" ]; then
        echo "This configuration is for ${config.networking.hostName}, but this machine is $actual." >&2
        exit 1
      fi
    '';
  ```

  Ask the user where it goes:
  - (a) Recommended: `system/base/networking.nix`. `common/system.nix` (desktop
    and laptop), `hosts/server/configuration.nix` and
    `hosts/live-usb/configuration.nix` import it. One copy covers all four
    hosts, including `nrs live-usb` by mistake. Change its argument line from
    `{...}:` to `{ config, ... }:`. Its header comment names only
    NetworkManager, so add the check to it.
  - (b) Inline in `common/system.nix` and `hosts/server/configuration.nix`.
    This mirrors `checkHostName`. But `CLAUDE.md` lists only imports,
    `nix.settings` and `stateVersion` for `common/system.nix`. Live-usb stays
    without the check.
  - (c) A new module, such as `system/base/host-check.nix`. This needs the OK
    to create a file.
- **Also fix** `README.md:85-87`. Say that a pre-switch check stops
  `nixos-rebuild` on the wrong machine, and that `checkHostName` does the same
  for home-manager. The README is not STE, so treat it as human text. Show the
  user the new sentence.
- **Edge cases:**
  - Host rename. After a change of `networking.hostName`, the first switch
    fails, because `/etc/hostname` still holds the old name. Run that one switch
    as `sudo NIXOS_NO_CHECK=1 nixos-rebuild switch --flake ~/desktop-dotfiles#<host>`.
    `NIXOS_NO_CHECK=1 nrs <host>` does not work, because sudo resets the
    environment. The sudo form works: the default `wheel` rule gets the
    `SETENV` tag (`nixos/modules/security/sudo.nix:37-39` and `:258-261`), and
    this repo does not change sudo. I read this in the source. I did not run
    it.
  - Install from the live USB. `nixos-install` runs
    `switch-to-configuration boot` through `nixos-enter`. `nixos-enter.sh:104`
    first runs the activation script of the target, which writes the target's
    `/etc/hostname`. So the check is expected to pass. Not tested.
  - `nixos-rebuild build` and `build-vm` do not run `switch-to-configuration`.
    They never meet the check.
  - With `--target-host`, the check runs on the target against its own
    `/etc/hostname`. That is correct.
- **Needs the user's OK for:** the placement. Option (a) also changes the
  live-usb host.
- **Reaches and builds:** with (a), all four toplevels. With (b), desktop,
  laptop and server.

  ```sh
  nix build .#nixosConfigurations.desktop.config.system.build.toplevel
  nix build .#nixosConfigurations.laptop.config.system.build.toplevel
  nix build .#nixosConfigurations.server.config.system.build.toplevel
  nix build .#nixosConfigurations.live-usb.config.system.build.toplevel
  ```

- **Check after the change:** the `check` action runs only the pre-switch
  checks and changes nothing. On the desktop, the user runs:

  ```sh
  nix build .#nixosConfigurations.laptop.config.system.build.toplevel -o result-laptop
  sudo ./result-laptop/bin/switch-to-configuration check
  ```

  It must fail with `Pre-switch check 'hostName' failed`. The same test with
  the desktop toplevel must exit 0. sudo needs a password, so ask the user to
  run these lines with `! <command>`.
- **If we skip it:** one wrong word after `nrs` makes the next boot fail.
  Recovery needs an older generation from the boot menu.

### 2.2 Every account can read every key press on the machine

- **Status:** done 2026-12-13.
- **What this is:** all three accounts are in the `input` group:
  - `system/base/users/nansus.nix:22`
  - `system/base/users/work_user.nix:35`
  - `system/base/users/server.nix:21`

  The `input` group owns the raw keyboard and mouse devices,
  `/dev/input/event*`.
- **Problem:** on the desktop, `/dev/input/event*` is
  `crw-rw---- root input`. `getent group input` gives
  `input:x:174:nansus,nansus-work`. So any program of these accounts can open
  the keyboard device and read all key presses. That includes sudo passwords,
  the lock screen password, and keys typed in the session of the other
  account. Under Wayland, a normal program gets only the keys of its own
  window. The `input` group removes that limit.
- **Evidence that nothing needs it:** a search of the repo found no user of raw
  input. There is no waybar `keyboard-state` module, no ydotool, no evtest, no
  evdev tool and no uinput tool. Gamepads do not need the group. systemd's
  `uaccess` rule gives the logged-in user access to joystick devices. The
  `input` group does not open hidraw or uinput devices, so Steam Input does not
  depend on it. I did not test a gamepad.
- **Fix:** delete the `"input"` line in each of the three lists.

  ```nix
  	"lp"
  	"audio"
  ```

- **Edge case:** group changes apply at the next login. Running sessions keep
  the old groups.
- **Needs the user's OK for:** `CLAUDE.md` "Edit user accounts, groups".
  `server.nix` also changes the server host.
- **Reaches and builds:** desktop and laptop toplevels (`nansus.nix` and
  `work_user.nix` through `common/system.nix`). Server toplevel (`server.nix`).
- **Check after the change:** after the switch and a new login, `id` shows no
  `input`. `test -r /dev/input/event0 && echo readable || echo denied` prints
  `denied`. Keyboard, mouse, Hyprland and waybar work. A gamepad works in
  Steam.
- **If we skip it:** one bad package, script or game can record every password
  that you type. Nothing shows it.

### 2.3 Holding F5 or F6 queues brightness writes on the desktop

- **Status:** done 2026-12-13. The binds moved out of the common
  `Keybinds.lua`, into the host `Monitors.lua` files. The desktop binds F5
  and F6 to `ddcutil` under `flock -n`. The laptop binds
  `XF86MonBrightnessUp` and `XF86MonBrightnessDown` to `brightnessctl`.
- **What this is:** `common/.config/hypr/UserConfigs/Keybinds.lua:167-174`.
  Both Hyprland hosts load this file.

  ```lua
  -- -------- Brightness Settings -------------
  -- Laptop
  hl.bind("F6", hl.dsp.exec_cmd("brightnessctl -d intel_backlight s 5%+"), { repeating = true })
  hl.bind("F5", hl.dsp.exec_cmd("brightnessctl -d intel_backlight s 5%-"), { repeating = true })

  -- Desktop
  hl.bind("F6", hl.dsp.exec_cmd("ddcutil --bus 8 --noverify setvcp 10 + 10"), { repeating = true })
  hl.bind("F5", hl.dsp.exec_cmd("ddcutil --bus 8 --noverify setvcp 10 - 10"), { repeating = true })
  ```

  DDC/CI is a link over the display cable. It lets a program set the
  brightness of the monitor. `ddcutil` is the tool that uses it.
- **Problem:**
  - Hyprland runs every bind that matches a key. `hyprctl binds` on the
    desktop listed all four binds, with modmask 0 and the repeat flag. So each
    press runs two commands, and one of them always fails. The desktop has no
    `intel_backlight`. The laptop has no `ddcutil`, because only
    `hosts/desktop/configuration.nix:30` imports `system/hardware/ddc.nix`.
  - Key repeat is `repeat_rate = 50` and `repeat_delay = 300` in both host
    `Settings.lua` files. After 300 ms a held key fires 50 times a second. A
    one-second hold starts about 36 ddcutil processes.
  - One ddcutil call on bus 8 takes about 0.32 s. ddcutil 3.0.2 locks the bus
    across processes by default, so the calls wait in a queue. 36 calls take
    about 11 s. The brightness keeps changing after you release the key.
  - `common/.config/hypr/scripts/brightness.sh:31-32` has a `flock -n` guard
    for this case. `flock -n` skips a call while another call holds the lock.
    No live bind calls the script.
- **Evidence:**
  - `hyprctl binds`, run outside the sandbox.
  - `/sys/class/backlight` on the desktop is empty. So `brightness.sh` takes
    its ddcutil branch there.
  - The running waybar catches signal RTMIN+8. Bit 41 is set in its `SigCgt`
    mask `fffffffd80010a02` (checked by hand). So the
    `pkill -RTMIN+8 -x .waybar-wrapped` at `brightness.sh:39` does not stop
    waybar.
- **Fix, option A** (one bind per key, uses the existing script). Replace lines
  167-174:

  ```lua
  -- -------- Brightness Settings -------------
  hl.bind("F6", hl.dsp.exec_cmd("bash " .. configs .. "/scripts/brightness.sh up"), { repeating = true })
  hl.bind("F5", hl.dsp.exec_cmd("bash " .. configs .. "/scripts/brightness.sh down"), { repeating = true })
  ```

  `configs` is a global from `common/.config/hypr/hyprland.lua:6`.
  `Keybinds.lua:116` calls `gamemode.sh` the same way. To keep the laptop
  behavior of today, also change `brightness.sh`:
  - lines 21-22: `backlight_step="5%+"` and `backlight_step="5%-"`.
  - line 28: `exec brightnessctl -d intel_backlight s "$backlight_step"`.

  The `-d intel_backlight` choice needs the user's answer. The laptop panel
  runs on the iGPU with PRIME offload. If the BIOS MUX goes to Discrete,
  `intel_backlight` can disappear. Then `-c backlight` picks the first
  backlight device instead. I could not check the laptop.
- **Fix, option B** (smallest, keeps the direct calls). Give the two ddcutil
  binds the lock of the script:

  ```lua
  hl.bind("F6", hl.dsp.exec_cmd("flock -n " .. os.getenv("XDG_RUNTIME_DIR") .. "/brightness.lock ddcutil --bus 8 --noverify setvcp 10 + 10"), { repeating = true })
  hl.bind("F5", hl.dsp.exec_cmd("flock -n " .. os.getenv("XDG_RUNTIME_DIR") .. "/brightness.lock ddcutil --bus 8 --noverify setvcp 10 - 10"), { repeating = true })
  ```

  This stops the queue. The failed command of the other host stays on each
  press. `brightness.sh` then has no live caller. Only the commented waybar
  block at `hosts/desktop/.config/waybar/config.jsonc:228-235` names it.
- **Linked work:** `hosts/desktop/docs/DISPLAY-NOTES.md:38-41` describes the
  brightness path. Fix it after this choice (see 3.1).
- **Needs the user's OK for:** option A or B. Option A partly reverts
  `d187ad5`.
- **Reaches and builds:** the four home targets of desktop and laptop.
  `serverPrefixes` takes no `hypr/UserConfigs/` file and no `brightness.sh`, so
  `server@server` is not reached.

  ```sh
  nix build '.#homeConfigurations."nansus@desktop".activationPackage'
  nix build '.#homeConfigurations."nansus-work@desktop".activationPackage'
  nix build '.#homeConfigurations."nansus@laptop".activationPackage'
  nix build '.#homeConfigurations."nansus-work@laptop".activationPackage'
  ```

- **Check after the change:** after `hms` and `hyprctl reload`,
  `hyprctl binds` shows one F6 bind with option A, or two with option B. Hold F6
  for one second on the desktop. `pgrep -c ddcutil` stays at 1 or less. The
  brightness stops within about 0.3 s after you release the key.
- **If we skip it:** a held key on the desktop overshoots the brightness and
  sends seconds of extra DDC writes.

## 3. Should fix

### 3.1 The laptop hibernate plan names a swap disk that does not exist

- **Status:** done 2026-12-13.
- **What this is:** `hosts/laptop/docs/HARDWARE-NOTES.md` lists the steps to
  turn on hibernate. `hosts/desktop/docs/DISPLAY-NOTES.md` describes HDR and
  brightness on the desktop.
- **Problem:**
  - `HARDWARE-NOTES.md:15-16` and `:22-23` name the swap partition
    `12a39c00-399d-44d2-91e6-3b731defcc4a`. They call it the "same UUID as
    `swapDevices` in `hardware.nix`". Commit `d187ad5` changed the root, boot
    and swap UUIDs in `hosts/laptop/hardware.nix`. The swap is now
    `9485d2b9-9232-4481-8c42-a7c89b4403b9` (`hardware.nix:28`). With the old
    value, resume looks for a missing disk, and the saved session is lost.
  - `HARDWARE-NOTES.md:45` and `:84` name `ENV-Variables.conf`. The file is
    `hosts/laptop/.config/hypr/UserConfigs/ENV-Variables.lua`.
  - `DISPLAY-NOTES.md:4-5, 29, 34, 39, 99` name `Monitors.conf`,
    `Settings.conf` and `Keybinds.conf`. They are `.lua` files now. Line 29
    also names a `monitorv2` block. The Lua file uses one `hl.monitor({ ... })`
    call.
  - `DISPLAY-NOTES.md:34-36` says that the laptop "keeps `cm, hdr` always on".
    `hosts/laptop/.config/hypr/UserConfigs/Monitors.lua:15` has
    `cm = "auto"`.
  - `DISPLAY-NOTES.md:38-41` says that F5 and F6 run `brightness.sh`, which
    uses `brightnessctl -c backlight` on the laptop. Today the binds call the
    tools directly (2.3).
- **Fix:**
  - HARDWARE-NOTES line 16 and step 2: do not copy a UUID. Write "the `device`
    of `swapDevices` in `hosts/laptop/hardware.nix`". On the laptop,
    `lsblk -f` confirms that the UUID exists.
  - Change `.conf` to `.lua` in both notes. Change "`monitorv2` block" to
    "`hl.monitor` call".
  - DISPLAY-NOTES 34-36: the laptop also uses `cm = "auto"`. Its brightness goes
    through `intel_backlight`, so the HDR state does not block it.
  - DISPLAY-NOTES 38-41: write this after the 2.3 choice. With option A, the
    text is true again with `-d intel_backlight`. With option B, say that the
    keys call brightnessctl and ddcutil directly, and that the ddcutil binds
    hold the lock.
- **Needs the user's OK for:** no rule. Show the user the changed lines.
- **Reaches and builds:** nothing. No layer links these notes.
- **If we skip it:** the first hibernate test on the laptop loses the open
  session. Readers trust false brightness and HDR notes.

### 3.2 Two old audit reports look like open work

- **Status:** done 2026-12-13. The two decisions are in
  `docs/system-modules-refactor.md`, section "Decisions from the 2026-11-21
  audit".
- **What this is:** `docs/AUDIT-findings-server-and-unfree.md` (97 lines) and
  `docs/zsh_theme-audit.md` (136 lines).
- **Problem:** every item in them is closed. Section 8 gives the evidence for
  each item. They also name paths that do not exist: `system/app/`,
  `system/base/shells/zsh.nix` and `hosts/Server/theme.nix`.
- **Catch:** `docs/AUDIT-findings-server-and-unfree.md:3` is the only record of
  two user decisions. Finding 1 of the 2026-11-21 audit (the live-usb empty
  root password) and finding 2 (the nansus-work account on the server) "are
  not being fixed". Copy that record to a durable place before you delete the
  file. `docs/system-modules-refactor.md` already records user decisions. Ask
  the user where.
- **Fix:** keep the decisions, then delete both files. Git history keeps them.
- **Needs the user's OK for:** "Delete any file".
- **Reaches and builds:** nothing.
- **If we skip it:** a reader or an agent redoes closed work in paths that no
  longer exist.

### 3.3 Desktop and laptop keep two copies of two files

- **Status:** declined. Part 1: the two `foot.ini` files now differ in
  `pad`. Part 2: only comments differ in `Settings.lua`.
- **What this is:**
  - `hosts/desktop/.config/foot/foot.ini` and
    `hosts/laptop/.config/foot/foot.ini`, 61 lines each.
  - `hosts/desktop/.config/hypr/UserConfigs/Settings.lua` (160 lines) and
    `hosts/laptop/.config/hypr/UserConfigs/Settings.lua` (164 lines).
- **Problem:** `CLAUDE.md` puts a file in a host layer when it differs on that
  host. The two `foot.ini` files are byte-identical (`cmp` finds no
  difference). The two `Settings.lua` files set the same values. A change to
  the font size or the key repeat needs two edits. A missed copy makes the
  hosts drift apart.
- **Part 1, foot.ini:**
  - Move `hosts/desktop/.config/foot/foot.ini` to
    `common/.config/foot/foot.ini`. Delete `hosts/laptop/.config/foot/foot.ini`.
  - The server and live-usb keep their own files. `serverPrefixes` has no
    `foot/` entry. `system/live-usb/live-usb-dotfiles.nix:26` reads
    `hosts/live-usb/.config/foot/foot.ini`. No `users/*/.config/foot/` exists.
  - Update these machine-written comments. They say that each host holds its
    own `foot.ini`:
    - `system/terminal/foot/home.nix:2-3`
    - `system/terminal/foot/nixos.nix:6`
    - `common/lib/render-foot-colors.nix:7`
  - `foot.ini:6-7` has a stale comment too. See 5.3.
  - `git add` the new file before you build. The flake sees only files that
    git tracks.
- **Part 2, Settings.lua:** ask the user first.
  - `common/.config/hypr/hyprland.lua:15` says "ENV-Variables, Settings and
    Monitors come from the host layer."
  - Only three comment blocks differ. They describe different hardware. A
    shared file needs both texts with host labels, or neither. The diff,
    desktop first:

    ```diff
    58,59d57
    <         -- This block does nothing here, because this host has no touchpad. It
    <         -- matches hosts/laptop.
    123,125c121,129
    <         -- This option gives the buffer of a fullscreen game directly to the
    <         -- display controller, with no composition. Run "hyprctl monitors" to
    <         -- check it: directScanoutTo names the window when the window is alone.
    ---
    >         -- This option applies to fullscreen content from the iGPU only: video and
    >         -- lighter native programs. It does not apply to a game that starts with
    >         -- nvidia-offload.
    >         -- This host uses PRIME offload, and the panel runs on the iGPU. See
    >         -- system/hardware/nvidia_prime_power.nix and the 4 commented
    >         -- nvidia-primary variables in ENV-Variables.lua.
    >         -- A buffer from the dGPU therefore crosses between 2 GPUs, and the display
    >         -- controller cannot read it directly. A change of the BIOS MUX to Discrete
    >         -- removes that limit.
    136,138c140,142
    <         -- srgb at rest also allows brightness control through ddcutil. This panel
    <         -- refuses a DDC write while it is in HDR, and it has no backlight class
    <         -- device. See common/.config/hypr/scripts/brightness.sh.
    ---
    >         -- Panel brightness goes through intel_backlight, not ddcutil, so it stays
    >         -- usable regardless of the HDR state. See waybar's backlight module in
    >         -- hosts/laptop/.config/waybar/config.jsonc.
    ```

  - If the user agrees: create `common/.config/hypr/UserConfigs/Settings.lua`
    from one copy, merge the three blocks, and delete both host copies. Change
    `hyprland.lua:15` to "ENV-Variables and Monitors come from the host layer."
    No `users/*/.config/hypr/UserConfigs/Settings.lua` exists. The server loads
    no Hyprland file.
  - If the user declines, mark part 2 declined.
- **Needs the user's OK for:** "Create a file", "Delete any file" and "Move or
  rename a file". Part 2 also changes comments.
- **Reaches and builds:** the four home targets of desktop and laptop. Not
  `server@server`. Not live-usb.
- **If we skip it:** the next change to the terminal font or the key repeat
  reaches only one machine.

### 3.4 An old copy of CLAUDE.md is linked into every `~/.claude`

- **Status:** done 2026-12-13. The file is deleted. The `versions/` filter
  was not added.
- **What this is:** `common/.claude/caveman-karpanthy-pontyail-CLAUDE.md`, 67
  lines. It is an older version of `common/.claude/CLAUDE.md`. Its Speak layer
  is "caveman", not "STE". It also lacks the Build rule about comments and the
  "stop STE" switch.
- **Problem:** claude-code loads `~/.claude/CLAUDE.md`. No file imports this
  copy. But `common/claude-files.nix` links every file under `common/.claude/`
  except `settings.json`. So the copy lands in `~/.claude/` for all three
  accounts. `system/dev/claude-code.nix` is imported by
  `users/nansus/home.nix:19`, `users/nansus-work/home.nix:17` and
  `users/server/home.nix:8`. `CLAUDE.md` rule 6 sends old variants to
  `versions/`. But `claude-files.nix:33-35` has no `versions/` filter, unlike
  `config-files.nix:22`. So a file in `common/.claude/versions/` would still be
  linked.
- **Fix:** delete the file. To keep it as an old variant instead, move it to
  `common/.claude/versions/` and add the filter:

  ```nix
    (builtins.filter
      (path: baseNameOf (toString path) != "settings.json"
        && !(lib.hasInfix "/versions/" "/${lib.removePrefix "${toString dir}/" (toString path)}"))
      (lib.filesystem.listFilesRecursive dir)))
  ```

  Do not copy the `.md` filter from `config-files.nix`, because `CLAUDE.md` is
  itself a `.md` file. Add one sentence about `versions/` to the comment at
  `claude-files.nix:17-26`.
- **Needs the user's OK for:** "Delete any file", or "Move or rename a file".
- **Reaches and builds:** all five home targets.
- **Check after the change:** after `hms`,
  `ls ~/.claude/caveman-karpanthy-pontyail-CLAUDE.md` reports no such file.
  home-manager removes links that the new generation does not have.
- **If we skip it:** a dead copy of the rules sits next to the live file. An
  edit can go to the wrong file.

## 4. Nice to have

### 4.1 Seven lines and one file do nothing

- **Status:** items 1, 2 and 4 done 2026-12-13. Items 3 and 5 open.
- **Items:**
  1. `common/.config/hypr/UserConfigs/Keybinds.lua:70`:
     `hl.bind(mainMod .. " + C", hl.dsp.exec_cmd("code"))`. No module installs
     VS Code. `command -v code` finds nothing on the desktop. Fix: delete the
     line, or ask whether the user wants the editor.
  2. `hosts/desktop/.config/hypr/UserConfigs/ENV-Variables.lua:72`:
     `hl.env("WLR_DRM_NO_ATOMIC", "1")`. wlroots, the library under sway, reads
     this name. Hyprland 0.57.2 uses aquamarine 0.16.0. The aquamarine library
     has 2 hits for `AQ_NO_ATOMIC` and 0 for `WLR_DRM_NO_ATOMIC`. The Hyprland
     binary has 0 hits too. So the line does nothing. Fix: delete line 72. KMS
     (kernel mode setting) is the kernel interface that sets display modes.
     "Atomic" KMS applies all changes in one step. If the user wants the older
     non-atomic path, rename the line to `AQ_NO_ATOMIC` and test it, because
     that changes behavior. The comment at line 64 is human-written. Leave it.
  3. `hosts/live-usb/configuration.nix:28`: `services.gvfs.enable = false;`.
     `definitionsWithLocations` shows this line as the only definition. The
     default is already false (`mkEnableOption`). Fix: delete the line.
  4. `system/base/users/work_user.nix:30-33`: the `vboxusers` and `libvirtd`
     entries with their two comments. No `virtualisation.*` option exists in
     the repo. `getent group vboxusers libvirtd` finds neither group on the
     desktop. A name in `extraGroups` does not create a group. Fix: delete the
     four lines. The two comments are human-written. They go with their code.
  5. `common/.config/fastfetch/Succesfull-teeth-chesire-cat`, 32 lines. Only
     the commented-out option at `common/.config/fastfetch/config.jsonc:4` names
     it. Line 5 loads `Succesfull-teeth-chesire-cat-v1`. The live image links
     `moved_chesire_cat_with_text`, not this file. Fix: move it to
     `common/.config/fastfetch/versions/` (rule 6), or delete it. Leave line 4,
     or ask.
- **Needs the user's OK for:** item 4 ("groups") and item 5 ("Move" or
  "Delete"). Item 2 changes only the desktop host. Item 3 changes only
  live-usb.
- **Reaches and builds:** items 1 and 5: the four home targets of desktop and
  laptop. Item 2: `nansus@desktop` and `nansus-work@desktop`. Item 3: the
  live-usb toplevel. Item 4: desktop and laptop toplevels.
- **If we skip it:** SUPER+C fails with no message. Each dead line costs a
  reader time.

## 5. Smaller items (chat item 4.2)

5.1 **Proton VPN GUI calls for accounts without the GUI.** Status: declined.
The GUI stays for nansus-work only.
`Keybinds.lua:74` (SUPER+V) runs `protonvpn-app`. `Keybinds.lua:96`
(CTRL+F3) runs `pkill -i protonvpn-app`. `system/terminal/zsh.nix:83` sets the
alias `vpn = "protonvpn-app"`. Only `users/nansus-work/home.nix:19` imports
`system/security/proton-vpn/home.nix`, which installs the GUI. So these work
for nansus-work. For nansus and the server account they do nothing. The user
decided on no Proton VPN GUI for nansus (`docs/system-modules-refactor.md:24-25`).
`docs/protonvpn-cli.md:115` already notes the alias. Fix: none, unless the
user asks.

5.2 **Two separate nixpkgs-stable imports.** Status: declined. No fix is
needed.
`system/apps/discord.nix:8` and `system/apps/freecad.nix:7` each run
`import inputs.nixpkgs-stable`. `common/home.nix:13` and `:15` import both
modules. So each home target of desktop and laptop evaluates nixpkgs-stable
twice. The discord copy sets `allowUnfree`, and the FreeCAD copy does not. The
only cost is evaluation time and memory. `flake.nix` makes no stable instance
to reuse. Fix: none needed.

5.3 **Stale comments.** Status: the `foot.ini` and `Monitors.lua` bullets
are done 2026-12-13. The other bullets are open.

- `users/nansus/.config/hypr/scripts/waybar-microphone.sh:2-3` and
  `users/nansus-work/.config/hypr/scripts/waybar-microphone.sh:2-3` say "copy
  of hosts/desktop/.config/hypr/scripts/waybar-microphone.sh". The shared
  script is `common/.config/hypr/scripts/waybar-microphone.sh`. These comments
  are not STE. Treat them as human-written, and ask.
- `hosts/desktop/.config/foot/foot.ini:6-7` and the laptop copy say that the
  colors come "from common/.config/foot/colors.ini or a host/user layer's
  override of it". No such file exists. `system/terminal/foot/home.nix`
  generates `~/.config/foot/colors.ini` from `common/palettes.nix` through
  `common/lib/render-foot-colors.nix`. An account replaces it with
  `lib.mkForce`, as `users/nansus/home.nix` does. Not STE: ask. Do this with
  3.3 part 1.
- `hosts/desktop/.config/hypr/UserConfigs/Monitors.lua:25-30`. The comment says
  "SDR black goes to 0 nits", but the value is `sdr_min_luminance = 10`. It says
  "Tune this value by eye between 150 and 250 nits", but the value is
  `sdr_max_luminance = 60`. The laptop copy matches its comments (0 and 200).
  These values are hardware calibration. Change the comments, never the
  values. The comments are machine-written, so `CLAUDE.md` allows the fix. Ask
  the user whether 10 and 60 are intended.
- `common/.config/hypr/scripts/brightness.sh:34-38` describes the
  `custom/backlight` waybar module of the desktop. That module is commented out
  at `hosts/desktop/.config/waybar/config.jsonc:228-235`. Leave it until the
  2.3 choice.
- Open since the 2.3 fix: no key runs `brightness.sh` now. These comments say
  that F5 and F6 run it: `brightness.sh:2-3` and `:11-13`,
  `waybar-backlight.sh:9`, and `hosts/desktop/.config/waybar/config.jsonc:222`
  and `:232`. They are not STE. Ask. The F5 and F6 binds send no RTMIN+8, so
  a restored `custom/backlight` module does not refresh after a key press.

5.4 **Shebang in a config file.** Status: done 2026-12-13.
`common/.config/hypr/hyprpaper.conf:1` is `#! /bin/bash`. hyprpaper reads `#`
lines as comments, so the line does no harm. Fix: delete the line. Ask,
because it may be human-written.

5.5 **The microphone module starts processes every second.** Status:
declined. No fix is needed.
`hosts/desktop/.config/waybar/config.jsonc:246-254` and
`hosts/server/.config/waybar/config.jsonc:218-226` run `waybar-microphone.sh`
with `"interval": 1`. Each run starts bash, wpctl and awk: about 3 processes a
second, all day. The laptop uses the native `pulseaudio#microphone` module of
waybar (`hosts/laptop/.config/waybar/config.jsonc:243-253`), which waits for
events. The native module loses the no-device branch of each account. The
account copies print empty text, so waybar hides the module. Fix: none needed.
If the user wants the change, rule 7 applies: ask about the server.

5.6 **Parked backlight module.** Status: open.
`hosts/desktop/.config/waybar/waybar-backlight.sh` has one caller, the
commented-out block at `hosts/desktop/.config/waybar/config.jsonc:228-235`. It
may be parked on purpose. Ask before any change.

## 6. Checked and fine: do not audit these again

- `nix flake check --no-build` passed for all four hosts on 2026-12-11. All
  five home targets evaluated to derivations. It ran outside the sandbox. No
  `nix build` ran.
- The staged `system/base/fonts.nix` rule rejects Unifont CSUR (comment at
  line 70). `fc-list` shows no CSUR. `fc-list ':charset=e4d0'` gives Font
  Awesome 7 Free Solid, so the zsh dirty glyph renders.
- The btop seed logic: `color_theme = "account.theme"` resolves to an existing
  theme file.
- Waybar runs each script as `bash $HOME/...`, so the exec bit of a script does
  not matter.
- The server waybar uses `sway/workspaces` and its own network interfaces.
- The repo holds no secrets: no keys, no tokens and no password hashes.
- The per-account copies of `waybar-microphone.sh` differ on purpose, in the
  no-device branch.
- `brightness.sh` sends RTMIN+8, and waybar catches it (2.3 evidence).

## 7. User decisions: do not raise them again

- The live-usb root password stays empty (`hosts/live-usb/configuration.nix:33`).
  Record: `docs/system-modules-refactor.md`, section "Decisions from the
  2026-11-21 audit".
- Finding 2 of the 2026-11-21 audit, the nansus-work account on the server, was
  not fixed by decision. Same record. Today `hosts/server/configuration.nix`
  imports only `users/server.nix`, and no `nansus-work@server` target exists.
- The host-name check exists in `common/home.nix` and `hosts/server/setup.nix`
  on purpose. Record: `docs/system-modules-refactor.md:50` ("Keep them the
  same").
- The server account keeps discord, libreoffice, dolphin, zen and qemu.
  Record: `docs/system-modules-refactor.md:46`.
- No `python3` and no Proton VPN GUI for nansus. Record:
  `docs/system-modules-refactor.md:24-25`.
- The per-account waybar style files are forks on purpose. Record: the header
  of `users/nansus/.config/waybar/style.css` and of
  `users/nansus-work/.config/waybar/style.css`.
- `common/lib/render-kak-legacy.nix` is frozen on purpose. Record: its header,
  lines 1-8.
- The TLP battery thresholds stay an open check on the laptop. Record:
  `hosts/laptop/docs/HARDWARE-NOTES.md:51-58`.
- Dropped for lack of a failing case: the time-to-full estimate in
  `common/.config/hypr/scripts/battery-minutes.awk`.

## 8. Old audits: closure evidence

`docs/zsh_theme-audit.md`, for the file
`common/.config/oh-my-zsh/custom/themes/zsh_theme`:

1. PROMPT2: done. Line 134 is `PROMPT2='%F{244}\ %{$reset_color%}'`.
2. The U+E4D0 dirty glyph outside the font rule: decided. Lines 21-24 document
   the exception. `system/base/fonts.nix:70` keeps Font Awesome as its source.
3. Prompt glyphs from fallback fonts: that report asked for no fix.
4. `NCOLOR`: done. `grep NCOLOR` finds nothing.
5. Commented history: that report left it to the user.

`docs/AUDIT-findings-server-and-unfree.md`:

1. GUI apps on the server account: decided, kept (section 7).
2. `allowUnfree` set twice: done. Among the NixOS modules, only
   `system/base/unfree_software.nix:7` sets it. `flake.nix:78`,
   `system/apps/discord.nix:11` and `common/.config/nixpkgs/config.nix:3` set it
   for other nixpkgs instances.
3. The comment about `hosts/Server/theme.nix` in `common/palettes.nix`: done.
   No `theme.nix` reference is left in `common/palettes.nix`.

## 9. How to run Nix checks in this environment

9.1 The Bash tool runs in a bubblewrap sandbox by default. Nix fails there for
three reasons, in this order:

1. `~/.cache/nix/fetcher-locks` is read-only. Workaround:
   `export XDG_CACHE_HOME=$TMPDIR/nixcache`.
2. The sandbox puts placeholder character devices in the repo root, such as
   `.gitmodules`, `.bashrc` and `.idea`. Nix fails with "parsing .gitmodules
   file ... locked: Permission denied". Workaround:
   `git checkout-index -a --prefix=$TMPDIR/repo/`, then use the flake
   `path:$TMPDIR/repo`. This copy holds only staged content, so `git add` your
   edits first.
3. The Nix daemon socket is blocked: "cannot create Unix domain socket:
   Operation not permitted". No workaround exists inside the sandbox.

9.2 Start in the sandbox as usual. Each of the three errors above is a sandbox
failure, not a repo problem. After one of them, run the same command again
outside the sandbox (`dangerouslyDisableSandbox: true`). That call needs the
user's approval. Outside the sandbox, the plain commands work in the repo:

```sh
cd ~/desktop-dotfiles
timeout 1200 nix flake check --no-build 2>&1 | tail -40
nix build .#nixosConfigurations.<host>.config.system.build.toplevel
nix build '.#homeConfigurations."<user>@<host>".activationPackage'
```

9.3 Three other checks failed in the sandbox on 2026-12-11 and worked outside
it: `ls /dev/input` (the sandbox hides device nodes), `hyprctl` (the Hyprland
socket), and `pgrep` or `/proc` for session processes (the sandbox has its own
process namespace). Retry them outside the sandbox only after they fail.

9.4 New files are invisible to the flake until `git add` stages them. Staging
is not a commit. A commit needs the user's OK.

9.5 Never run `nixos-rebuild switch` or `home-manager switch` without the
user's OK.

## 10. Not checked

- No `nix build` ran. Only evaluation ran.
- Nothing ran on the laptop or the server. All laptop facts come from the
  repo: the swap UUID, `intel_backlight` and TLP.
- I did not read the 53 files in `versions/` folders.
- I only skimmed the waybar CSS bodies, the fastfetch and btop configs, the
  claude theme JSON files, `docs/pastel-rainbow-theme.md` and
  `docs/git-symbols.md`.
- I did not test the Hyprland Lua calls in
  `common/.config/hypr/scripts/gamemode.sh` against the Hyprland source.
- I did not test gamepads without the `input` group (2.2), or a
  `nixos-install` with the pre-switch check (2.1).

## 11. Facts at audit time

- Desktop: kernel 6.18.67, Hyprland 0.57.2 with a Lua config, aquamarine
  0.16.0 and ddcutil 3.0.2. The monitor is an ASUS VG34VQL1B on DP-3, with
  DDC/CI on i2c bus 8. The GPU is an RTX 3070.
- Laptop: Lenovo Legion 16ITHg6. PRIME offload, with the panel on the iGPU
  (`intel_backlight`).
- Flake inputs: nixpkgs unstable, nixpkgs-stable `nixos-26.11`, home-manager
  master, nixos-hardware, rose-pine-hyprcursor and zen-browser.
- The nixpkgs source of the desktop system:
  `/nix/store/can227ik7k7gqn0bv7k4ccl6jnwl8s9r-5nkhmqz763hkvibmrjbwfapcvva1zmcx-source`.
  If it is gone, find the current one with
  `nix eval --raw .#nixosConfigurations.desktop.pkgs.path` (sandbox off).

## 12. Verdict and order

Verdict: fix 2.1 first. It is one built-in setting, and it prevents a boot
failure. Then fix 2.2 and 2.3.

1. 2.1. Ask about the placement first.
2. 2.2. Ask, because it edits groups.
3. 2.3. Ask: option A or option B. Then fix the notes in 3.1 to match.
4. 3.4 and 3.2. Both delete files. For 3.2, keep the two decisions first.
5. 3.3. Part 2 may be declined.
6. 4.1, then the items of section 5 that the user wants.

Lean: about -555 lines and 0 dependencies, if the user accepts 3.2, 3.3, 3.4
and 4.1.
