# This makes the kdeglobals baseline file of every KDE Frameworks
# application. It holds no palette values.
#
# The file holds no [Colors:View] group. KHintsSettings::loadPalettes of
# plasma-integration therefore builds the baseline palette from the .colors
# file that General/ColorScheme names, or from BreezeLight when that file
# does not exist. Dolphin replaces that palette with its own scheme, which
# common/renders/render-dolphin.nix makes.
''
# Baseline settings of every KDE Frameworks application.
# common/renders/render-kdeglobals.nix makes this file.

[General]
ColorScheme=PastelRainbow

[Icons]
Theme=Papirus-Dark
''
