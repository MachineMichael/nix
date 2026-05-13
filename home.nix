{ config, pkgs, ... }: {
	home = {
		username = "michael";
		homeDirectory = "/home/michael";
		stateVersion = "25.11";
	};
	programs.bash = {
		enable = true;
		shellAliases = {
			nrs = "sudo nixos-rebuild switch --flake /home/michael/nix/";
			nrsu = "sudo nixos-rebuild switch --flake /home/michael/nix/ --upgrade";
			ff = "clear; fastfetch";
			ed = "nvim";
			ednix = "nvim ~/nix/";
		};
		initExtra = ''
			PS1='\[\e[1;7m\]\u\[\e[0m\] \[\e[2;3m\]\W\[\e[0m\] '
		'';
	};
	programs.yazi = {
		enable = true;
		settings = {
			mgr = {
				ratio = [ 1 2 3 ];
				show_hidden = true;
			};
		};
		shellWrapperName = "y";
	};
	programs.neovim = {
		enable = true;
		extraConfig = ''set number relativenumber'';
		withRuby = false;
		withPython3 = false;
	};
	programs.alacritty = {
		enable = true;
	};
	programs.xwallpaper.enable = true;
	# inputs.oxwm = {
	# 	enable =true;
	# };
}
