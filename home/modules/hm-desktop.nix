{ config, pkgs, pkgs-unstable, ... }:
{
	home.packages = with pkgs; [
		pcmanfm
		wofi
		swaybg
		swaynotificationcenter
		swaylock
		swayidle
		swayosd
		wl-clipboard
		cliphist
		grim
		slurp
		seahorse
		pavucontrol
		libnotify
	];

	gtk = {
		enable = true;
		theme = {
			name = "Gruvbox-Dark";
			package = pkgs.gruvbox-gtk-theme;
		};
		iconTheme = {
			name = "Papirus-Dark";
			package = pkgs.papirus-icon-theme;
		};
		cursorTheme = {
			name = "Bibata-Modern-Classic";
			package = pkgs.bibata-cursors;
			size = 24;
		};
	};
	
	qt = {
		enable = true;
		platformTheme.name = "gtk";
		style.name = "adwaita-dark";
	};

	home.pointerCursor = {
		name = "Bibata-Modern-Classic";
		package = pkgs.bibata-cursors;
		size = 24;
		gtk.enable = true;
	};

	# Sway
	wayland.windowManager.sway = {
		enable = true;
	#	package = pkgs.swayfx;
	#	checkConfig = false;
		config = {
			modifier = "Mod4";
			terminal = "ghostty";
			menu = "wofi --show drun";
			floating.modifier = "Mod4";

			window.titlebar = false;
			
			seat."*".xcursor_theme = "Bibata-Modern-Classic 24";
			
			output = {
				"DP-1" = {
					position = "1920,0";
					resolution = "1920x1080";
				};
				"HDMI-A-1" = {
					position = "0,0";
					resolution = "1920x1080";
				};
			};		
#			output = {
#				"*" = {
#					bg = "/home/omniwench/Pictures/Walls/ign_evening.png fill";
#				};
#			};

			keybindings = let
				mod = "Mod4";
			in {
				"${mod}+Return" = "exec ghostty";
				"${mod}+d" = "exec wofi --show drun";
				"${mod}+shift+q"= "kill";
				"${mod}+shift+c" = "reload";
				"${mod}+shift+e" = "exec swaynag -t warning -m 'Exit sway?' -B 'Yes' 'swaymsg exit'";
				"${mod}+l" = "exec swaylock";

				"${mod}+1" = "workspace number 1";
				"${mod}+2" = "workspace number 2";
				"${mod}+3" = "workspace number 3";
				"${mod}+4" = "workspace number 4";
				"${mod}+shift+1" = "move container to workspace number 1";
				"${mod}+shift+2" = "move container to workspace number 2";
				"${mod}+shift+3" = "move container to workspace number 3";
				"${mod}+shift+4" = "move container to workspace number 4";

				"Print" = "exec grim -g \"$(slurp)\" - | wl-copy";
			};

			bars = []; # disables inbuilt bar
		};

		extraConfig = ''
			exec swayidle -w timeout 300 'swaylock -f' timeout 600 'swaymsg "output * dpms off"' resume 'swaymsg "output * dpms on"'
			exec wl-paste --watch cliphist store
	#		exec swaybg -o "*" -i /home/omniwench/Pictures/Walls/ign_evening.png -m fill

			# window appearance
	#		default_border pixel 2
	#		default_floatomg_border pixel 2
	#		gaps inner 8
	#		gaps outer 4
	#		smart_on

	#		# gruvbox themed borders
	#		client.focused 			#b8bb6 #282828 #ebdbb2 #b8bb26 #b8bb26
	#		client.focused_inactive		#504945 #282828 #a89984 #504945 #504945
	#		client.unfocused		#3c3836 #282828 #a89984 #3c3836 #3c3836
	#		client.urgent			#fb4934 #282828 #fbf1c7 #fb4934 #fb4934

	#		# swayfx
	#		blur enable
	#		blur_xray disable
	#		blur_passes 2
	#		blur_radius 5

	#		corner_radius 8
	#		shadows enable
	#		shadow_blur_radius 20
	#		shadow_color #00000070
		'';
	};
	programs.waybar = {
		enable = true;
		systemd.enable = true;
		settings =  {
			mainBar = {
				layer = "top";
				position = "top";
				height = 30;
				modules-left = [ "sway/workspaces" "sway/mode" ];
				modules-center = [ "clock" ];
				modules-right = ["pulseaudio" "network" "tray" ];

				"sway/workspaces" = {
					disable-scroll = true;
				};
				clock = {
					format = "{:%d-%m-%Y %H:%M}";
				};
				pulseaudio = {
					format = "{volume}% {icon}";
					format-muted = "muted";
				};
				network = {
					format-wifi = "{essid} ({signalStrength}%)";
					format-ethernet = "eth";
					format-disconnected = "disconnected";
				};
			};
		};
		style = ''
			* {
			font-family: "JetBrainsMono Nerd Font";
			font-size: 13px;
			}
			window#waybar {
				background-color: #282828;
				color: #ebdbb2;
			}
		'';
	};
	services.swaync = {
		enable = true;
		settings = {};
		style = "";
	};

	# Ghostty Terminal
	programs.ghostty = {
		enable = true;
		settings = {
			theme = "Gruvbox Material Dark";
			font-family = "JetBrainsMono Nerd Font";
			font-size = 11;
		};
	};
}
