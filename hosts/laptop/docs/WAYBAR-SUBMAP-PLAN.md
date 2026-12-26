# Plan: submap mark in the laptop waybar

Status: applied and built. Nobody has switched or tested it on the laptop yet.
The laptop test is in "Checks".

Read `CLAUDE.md` at the repo root before you continue. It overrides
`~/.claude/CLAUDE.md` inside this repo.

## Goal

The laptop waybar shows a mark (a Nerd Font glyph) to the left of the clock
module. The mark shows only while a Hyprland submap is active. On the laptop
the only submap is `sleep`.

## Current state of the machine

### The sleep submap

- `hosts/laptop/.config/hypr/UserConfigs/SleepKeys.lua` defines the submap.
  `SUPER + Escape` enters the `sleep` submap. In the submap, `S` suspends, `H`
  hibernates, `E` exits Hyprland and `Escape` leaves.
- `common/.config/hypr/UserConfigs/SleepKeys.lua` holds only comments. It is a
  placeholder. `common/.config/hypr/hyprland.lua` line 24 runs
  `require("UserConfigs.SleepKeys")` on every Hyprland host. On the desktop no
  host file exists, so the empty common file loads and the desktop gets no
  sleep binds. A missing file would give a load error.
- The user confirmed this layout. The submap stays laptop only, in the laptop
  `.config`. Do not move it into the common file. Do not delete the common
  placeholder.
- `common/config-files.nix` makes one symlink per file. A host or user layer
  file at the same relative path replaces the common file. `common/home.nix`
  merges the layers.

### The laptop waybar

- Config: `hosts/laptop/.config/waybar/config.jsonc`. It is a host layer file,
  so both laptop accounts read it: `nansus@laptop` and `nansus-work@laptop`.
- Current line:
  `"modules-left": ["clock", "hyprland/workspaces"],`
- `"spacing": 9` sets the gap between modules.
- Styles: account `nansus` reads `users/nansus/.config/waybar/style.css`.
  Account `nansus-work` reads `users/nansus-work/.config/waybar/style.css`.
- Both style files have this `#clock` rule, word for word:

  ```css
  #clock {
      border-radius: 12px;
      padding: 0 6px;
      margin: 0 2px;
      /* gap to the workspaces module on its right */
      margin-right: 16px;
      font-weight: bold;
      font-size: 16px;
      animation: fav-color-rainbow 210s infinite ease-in-out;
  }
  ```

- `@keyframes fav-color-rainbow` exists in `common/.config/waybar/effects.css`
  and in `users/nansus/.config/waybar/effects.css`.
- No `#submap` rule exists in any style file.

### Verified facts

- Waybar 0.16.0 is installed. Its binary contains the module name
  `hyprland/submap`.
- Hyprland 0.57.2 is installed and uses the Lua config. Its binary contains
  the string `submap`, which is the IPC event name. Nobody confirmed that the
  event fires with the Lua config. Test it on the laptop, see "Checks".
- `hyprland/submap` is a built-in waybar module. It shows its text while a
  submap is active. In the default map the text is empty and waybar hides the
  module. No script and no workaround is necessary, so the repo rule
  "Built-in options first" is met.

## Decisions by the user

1. Use the built-in `hyprland/submap` module, placed first in
   `modules-left`, to the left of the clock.
2. Style option (b): the mark matches `#clock`. It is bold, 16px, and uses the
   `fav-color-rainbow` animation.
3. Put the `#submap` rule in both style files, so both laptop accounts show the
   same mark.
4. Keep `"spacing": 9`. The visible gap between mark and clock is then 11px,
   because `#clock` also has `margin: 0 2px`.

## Open items

### 1. The glyph (resolved)

The glyph is U+F236, the Font Awesome "bed" icon. Nerd Fonts carry it at the
same code point as `nf-fa-bed`. Glyphs typed in chat reach the agent as a
plain space, so write the glyph in `config.jsonc` as the JSON escape
`"\uf236"`. Then the file holds no raw glyph bytes.

The waybar font is "Source Code Pro", which has no U+F236. Fontconfig falls
back to a font that has it, the same way as for the other icons in the bar.
On the desktop, `fc-list ':charset=f236'` lists FiraCode Nerd Font and
Cascadia Code NF. Confirm on the laptop with the same command.

### 2. Trailing space after the glyph (resolved)

The `format` has no trailing space. The `#submap` rule has `padding: 0 6px`,
which gives equal space on both sides of the glyph.

## Planned changes

Do not apply these before the user gives permission.

### `hosts/laptop/.config/waybar/config.jsonc`

Change the `modules-left` line:

```jsonc
    "modules-left": ["hyprland/submap", "clock", "hyprland/workspaces"],
```

Add this block next to the `"clock"` block:

```jsonc
    // Shows the mark while a Hyprland submap is active. In the normal map
    // the text is empty and waybar hides the module.
    "hyprland/submap": {
        "format": "\uf236",
        "tooltip": false
    },
```

The `format` has no `{}`, so the submap name does not show. The laptop has
one submap only, so one fixed mark is enough. A different mark for each
submap is not part of the plan.

### `users/nansus/.config/waybar/style.css` and `users/nansus-work/.config/waybar/style.css`

Add this rule after `#clock` in both files. It copies `#clock`, except for
the 16px right margin, which is the clock's gap to the workspaces:

```css
/* Mark of an active Hyprland submap, to the left of the clock */
#submap {
    border-radius: 12px;
    padding: 0 6px;
    margin: 0 2px;
    font-weight: bold;
    font-size: 16px;
    animation: fav-color-rainbow 210s infinite ease-in-out;
}
```

The desktop bars have no `hyprland/submap` module, so this rule has no effect
there.

## Scope rules for this change

- Change only the three files above.
- Do not change the desktop waybar or the server waybar. Repo rule 7 (copy to
  `hosts/server/.config/waybar/config.jsonc`) applies only to changes in the
  desktop waybar, so it does not apply here.
- Do not change any human-written comment. The comments in `config.jsonc`
  that do not follow STE are human-written.
- Do not commit, push, or run `nixos-rebuild switch` or
  `home-manager switch` without permission.

## Checks

After the change, build each host and account that the change reaches. Do
not switch.

    nix flake check
    nix build .#nixosConfigurations.laptop.config.system.build.toplevel
    nix build '.#homeConfigurations."nansus@laptop".activationPackage'
    nix build '.#homeConfigurations."nansus-work@laptop".activationPackage'

Both style files also reach the desktop accounts. `nansus@desktop` reads
`users/nansus/.config/waybar/style.css`, and `nansus-work@desktop` reads
`users/nansus-work/.config/waybar/style.css`. Build both:

    nix build '.#homeConfigurations."nansus@desktop".activationPackage'
    nix build '.#homeConfigurations."nansus-work@desktop".activationPackage'

On the laptop, after the user switches, test the IPC event. Run this, then
press `SUPER + Escape`:

    socat -U - UNIX-CONNECT:$XDG_RUNTIME_DIR/hypr/$HYPRLAND_INSTANCE_SIGNATURE/.socket2.sock | grep submap

The output must show `submap>>sleep`. Then press `Escape`. The mark must go
away from the bar.

## Related, not part of this plan

`hosts/laptop/docs/HARDWARE-NOTES.md` step 1 of the hibernate test is wrong.
`systemctl hibernate` writes `HibernateMode=` (default `platform shutdown`)
to `/sys/power/disk`, so a `test_resume` written before it has no effect.
The correct test goes around systemd:

    echo test_resume | sudo tee /sys/power/disk
    echo disk | sudo tee /sys/power/state

`/sys/power/disk` resets at reboot, so nothing needs to be disabled after the
test. The agent offered to correct the notes. The user has not answered.
