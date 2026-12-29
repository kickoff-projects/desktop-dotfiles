# This makes the kakoune colorscheme account.kak from a palette in
# common/palettes/. system/terminal/kakoune/home.nix calls it with the rainbow
# palette. users/server/home.nix and system/live-usb/live-usb-dotfiles.nix call
# it with the red palette.
# Every surface stays black. Error is the only face with a background that
# is not black.
# Two palette values are optional. warning is the colour of diagnostic
# warnings, and function is its default. rainbow is a list of 7 colours that
# replaces the rainbow1 to rainbow7 faces of kakrc.
{ p }:
''
# ${p.title}

# common/.config/kak/kakrc reads these two options for the mode tag.
declare-option str base0A 'rgb:${p.frame}'
declare-option str base0B 'rgb:${p.string}'

# code

set-face global value "rgb:${p.value}"
set-face global type "rgb:${p.type}"
set-face global variable "rgb:${p.variable}"
set-face global identifier variable
set-face global module "rgb:${p.module}"
set-face global function "rgb:${p.function}"
set-face global builtin "rgb:${p.function}+i"
set-face global string "rgb:${p.string}"
set-face global keyword "rgb:${p.keyword}+i"
set-face global operator "rgb:${p.operator}"
set-face global attribute "rgb:${p.meta}"
set-face global meta "rgb:${p.meta}"
set-face global comment "rgb:${p.comment}+i"
set-face global documentation comment
set-face global bracket Default
# kakrc gives the nix ';' this face.
set-face global comma "rgb:${p.cursor}"
# Work in progress for later: the faces of a nix interpolation. kakrc sets
# nix_interp now.
# kakrc gives the braces of a nix interpolation this face.
# set-face global nix_interp "rgb:${p.interp}"
# kakrc gives the code inside a nix interpolation this face.
# set-face global nix_interp_name "rgb:${p.interpInside}"
# The purple variant with a pink underline.
# set-face global nix_interp_name "rgb:${p.interpName},default,rgb:${p.interp}+u"

# markup

set-face global title "rgb:${p.keyword}+b"
set-face global header "rgb:${p.function}+b"
set-face global mono "rgb:${p.string}"
set-face global block "rgb:${p.string}"
set-face global link "rgb:${p.variable}+u"
set-face global list Default

# kakoune UI

set-face global Default "rgb:${p.text}"
set-face global PrimarySelection "rgb:${p.cursor}"
set-face global SecondarySelection "rgb:${p.cursorSecondary}"
set-face global PrimaryCursor "rgb:${p.cursor}+b"
set-face global SecondaryCursor "rgb:${p.cursorSecondary}+b"
set-face global PrimaryCursorEol "rgb:${p.background},rgb:${p.background}"
set-face global SecondaryCursorEol "rgb:${p.background},rgb:${p.background}"
set-face global LineNumbers "rgb:${p.comment}"
set-face global LineNumberCursor "rgb:${p.frame}+b"
set-face global LineNumbersWrapped "rgb:${p.faint}+i"
set-face global MenuForeground "rgb:${p.cursor}+b"
set-face global MenuBackground "rgb:${p.module},rgb:${p.background}"
set-face global MenuInfo "rgb:${p.frame}"
set-face global Information "rgb:${p.type}"
set-face global Error "rgb:${p.errorText},rgb:${p.error}"
set-face global DiagnosticError "rgb:${p.error}"
set-face global DiagnosticWarning "rgb:${p.warning or p.function}"
set-face global StatusLine "rgb:${p.cursor}"
set-face global StatusLineMode "rgb:${p.string}+i"
set-face global StatusLineInfo "rgb:${p.cursor}"
set-face global StatusLineValue "rgb:${p.function}"
set-face global StatusCursor "rgb:${p.promptCursor}"
set-face global Prompt "rgb:${p.keyword}"
set-face global MatchingChar "default,default+bu"
set-face global Whitespace "rgb:${p.faint}+f"
set-face global WrapMarker Whitespace
set-face global BufferPadding "rgb:${p.faint}"

# faces of the kakrc modeline

set-face global kak_mode_info "%opt{base0A}+i"
set-face global violet "rgb:${p.frame}"
set-face global row_color "rgb:${p.cursor}"
# The count of 2 or more selections.
set-face global cursors_count_multi "rgb:${p.error}"
''
+ (if p ? rainbow then ''

  # The characters of ''${NAME}. These lines replace the faces of kakrc.
  ${builtins.concatStringsSep "\n" (builtins.genList
    (i: "set-face global rainbow${toString (i + 1)} rgb:${builtins.elemAt p.rainbow i}")
    (builtins.length p.rainbow))}
'' else "")
