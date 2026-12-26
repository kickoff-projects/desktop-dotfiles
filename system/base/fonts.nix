# NixOS module.
# The system fonts and the default monospace, sans and emoji fonts.
# common/system.nix and hosts/server import this module.
{pkgs, ...}:

{
  # Add fonts to system
  fonts.packages = with pkgs; [
	nerd-fonts.fira-code
	source-code-pro
	corefonts
	noto-fonts-color-emoji
        noto-fonts
	cascadia-code
	font-awesome

	#roboto
	#noto-fonts
	#noto-fonts-cjk-sans
	#noto-fonts-cjk-serif
	#twemoji-color-font
	#victor-mono
	#iosevka-bin
	# applied as emoji in .dotfiles/system/base/fonts.nix
	# as "Noto Color Emoji"

	#nerdfonts
	# applied as monospace below, for every account
	#nerd-fonts.fira-mono
	#nerd-fonts.mononoki

	#hack-font
	#inconsolata
	#source-code-pro
	# applied as serif and sansSerif in
	# .dotfiles/system/base/fonts.nix as "Source Code Pro"
        #nerd-fonts.hack
	
  ];


  # Enable Fira Code as default font
   fonts.fontconfig = {
     enable = true;
     defaultFonts = {
       #monospace = [ "FiraCode Nerd Font" "DroidSansMono Nerd Font" "JetBrainsMono Nerd Font" ];
     
        #serif = [ "Fira Serif Nerd Font" ];
        #sansSerif = [ "Fira Code Nerd Font" ];
        #monospace = [ "Fira Code Nerd Font" ];
        #emoji = [ "Noto Color Emoji" ];

        #sansSerif = [ "Fira Code Nerd Font" ];
        #serif = [ "Fira Serif Nerd Font" ];
        #monospace = [ "inconsolata" ];
        #emoji = [ "Noto Color Emoji" ];

	#SO far the best!!
        serif = [ "Source Code Pro" ];
        sansSerif = [ "Source Code Pro" ];
        monospace = [ "FiraCode Nerd Font" ];
        emoji = [ "Noto Color Emoji" ];

        #serif = [ "Liberation Serif" ];
        #sansSerif = [ "Cantarell" ];
        #monospace = [ "Iosevka Nerd Font Mono" ];
        #emoji = [ "Noto Color Emoji" ];


       };
     # Fontconfig never selects Unifont CSUR. Its private-use glyphs hide the Font Awesome icons in the zsh prompt.
     localConf = ''
       <selectfont><rejectfont><pattern>
         <patelt name="family"><string>Unifont CSUR</string></patelt>
       </pattern></rejectfont></selectfont>
     '';
   };
}
