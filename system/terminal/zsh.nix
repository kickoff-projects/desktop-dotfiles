# NixOS module.
# Zsh with oh-my-zsh, its plugins and the shared prompt theme.
# common/system.nix, hosts/server and hosts/live-usb import this module.
{ config, lib, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
     fzf
     lsd
     #zsh
     #oh-my-zsh
     #oh-my-posh

  ];

  programs = {
  # Zsh configuration
      zsh = {
    	enable = true;
	enableCompletion = true;
      ohMyZsh = {
        enable = true;
	plugins = ["git"
		 "gh"
		 "virtualenv" 
		 "direnv"	
		 "fastfile"
		 "you-should-use"
		];
	# This package supplies the you-should-use plugin. The plugin shows a tip
	# when an alias exists for the command that you typed.
	customPkgs = [ pkgs.zsh-you-should-use ];
	theme = "";
	# good ones been:
	# jonathan, candy, gnzh,
	# strug, xiong-chiamiov,
 	# //kennethreitz\\, ys.
	# frontcube, rkj-repos,
	# kennethreitz  
      	};
      
      autosuggestions.enable = true;
      # Prefer the command that followed the same previous command in history.
      # If history has no match, suggest the Tab completion result.
      autosuggestions.strategy = [ "match_prev_cmd" "completion" ];
      syntaxHighlighting.enable = true;
      # A soft red for unknown commands. Its tone is near the foot green 4caf50.
      syntaxHighlighting.styles."unknown-token" = "fg=#ef5350,bold";

      # History files
      histSize = 10000;

      shellAliases = {
	nfu = "nix flake update";
	ncg = "nix-collect-garbage --delete-older-than";
	ncgo = "nix-collect-garbage -d";
	nd = "nix develop";
	ns = "nix-shell";

	c = "claude";
        cad = "freecad";


        # Set-up icons for files/folders in terminal using lsd
        ls = "lsd";
        l = "lsd -l --total-size";
        la = "lsd -a";
        lla = "lsd -la --total-size";
        lt = "lsd --tree";

	audio = "wpctl status";
	set-audio = "wpctl set-default";

	# Kill aliases
	pkd = "pkill -i discord";
	pks = "pkill -i steam";
	pk = "pkill -i";

	# annoying as hell to have .dotfiles and .dotnet
	# in a same place.
	".d" = "cd ~/desktop-dotfiles";
        ".c" = "cd ~/desktop-dotfiles/common/.config";
	".s" = "cd ~/desktop-dotfiles/system";
	".i" = "cd ~/school_stuff/Info_for_NixOS";
	".htb" = "cd ~/HTB_Lab";

	# Annoying as hell to also have swaybg and swayimg
	# My dumb ass strugling with this for ten minutes
	# just to remember this file isn't governed by home.nix :|
	# Remember to rebuild !!
	img = "swayimg -f";
	vpn = "protonvpn-app";
	".f" = "cd ~/school_stuff/Fontys_2026/MA-CSE_2026";
	".t" = "cd ~/school_stuff/Thesis";
	".r" = "cd ~/rust_projects";
        ".g" = "cd ~/General";


	# And here just to ease my workflow,
	# some aliases to jump to computer configs
	".desktop" = "cd ~/desktop-dotfiles/hosts/desktop";
	".laptop" = "cd ~/desktop-dotfiles/hosts/laptop";
	".server" = "cd ~/desktop-dotfiles/hosts/server";

	".dc" = "cd ~/desktop-dotfiles/hosts/desktop/.config";
	".lc" = "cd ~/desktop-dotfiles/hosts/laptop/.config";
	".sc" = "cd ~/desktop-dotfiles/hosts/server/.config";

	# nmap aliases
	nmap_open_ports = "nmap --open";
	nmap_list_interfaces = "nmap --iflist";
	nmap_slow = "sudo nmap -sS -v -T1";
	nmap_fin = "sudo nmap -sF -v";
	nmap_full = "sudo nmap -sS -T4 -PE -PP -PS80,443 -PY -g 53 -A -p1-65535 -v";
	nmap_check_for_firewall = "sudo nmap -sA -p1-65535 -v -T4";
	nmap_ping_through_firewall = "nmap -PS -PA";
	nmap_fast = "nmap -F -T5 --version-light --top-ports 300";
	nmap_detect_versions = "sudo nmap -sV -p1-65535 -O --osscan-guess -T4 -Pn";
	nmap_check_for_vulns = "nmap --script=vuln";
	nmap_full_udp = "sudo nmap -sS -sU -T4 -A -v -PE -PS22,25,80 -PA21,23,80,443,3389 ";
	nmap_traceroute = "sudo nmap -sP -PE -PS22,25,80 -PA21,23,80,3389 -PU -PO --traceroute ";
	nmap_full_with_scripts = "sudo nmap -sS -sU -T4 -A -v -PE -PP -PS21,22,23,25,80,113,31339 -PA80,113,443,10042 -PO --script all ";
	nmap_web_safe_osscan = "sudo nmap -p 80,443 -O -v --osscan-guess --fuzzy ";
	nmap_ping_scan = "nmap -n -sP";

	#speed = "librespeed-cli --no-icmp --server 51";
	speed = "librespeed-cli";

	# Python / jupyter aliases
	lab = "uv run --with jupyter jupyter lab";
      };

      interactiveShellInit = ''
	# Show the alias tip after the command output.
	YSU_MESSAGE_POSITION="after"
	# "g" matches every git command, so it gives no useful tip.
	# "ls" gives a tip for each lsd command.
	YSU_IGNORED_ALIASES=("g" "ls")

	# fzf takes the 16 terminal colours, so it follows foot on each host.
	# bg+ is the bar of the current line: slot 0. hl and hl+ are the
	# matching letters: the two magenta slots, 5 and 13.
	export FZF_DEFAULT_OPTS="--color=base16,bg+:0,hl:5,hl+:13"

	# NixOS aliases. These are functions, and not aliases, because the
	# target must go inside "--flake <path>#<target>". It cannot go after
	# that argument.
	# Both functions accept "desktop" and "nansus@desktop". hms adds the
	# missing user name, and nrs removes it.
	hms() {
	  local t=$1
	  if [[ -z $t ]]; then print -u2 "usage: hms <host|user@host>"; return 1; fi
	  [[ $t == *@* ]] || t=$USER@$t
	  home-manager switch --flake "$HOME/desktop-dotfiles#$t"
	}
	nrs() {
	  local t=$1
	  if [[ -z $t ]]; then print -u2 "usage: nrs <host|user@host>"; return 1; fi
	  sudo nixos-rebuild switch --flake "$HOME/desktop-dotfiles#''${t#*@}"
	}
      '';

      # promptInit runs after oh-my-zsh, so the fzf key bindings win over the
      # oh-my-zsh key bindings.
      promptInit = ''
	
	# the custom zsh theme from common/.config
	[ -f ~/.config/oh-my-zsh/custom/themes/zsh_theme ] && source ~/.config/oh-my-zsh/custom/themes/zsh_theme

        source <(fzf --zsh);
        '';
      }; 
   };
 
  environment.shells = with pkgs; [ zsh ];
}
