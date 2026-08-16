{ config, pkgs, pkgs-unstable, ... }:
{
	home.packages = with pkgs; [
		wl-clipboard
		cliphist
		grim
		slurp
		zip
		unzip
		utterly-nord-plasma
		nordzy-cursor-theme
	];

	# KDE Plasma configuration
	programs.plasma = {
		enable = true;
		configFile."ksmserverrc"."General"."loginMode" = "emptySession";

		workspace = {
			theme = "breeze-dark";
			colorScheme = "UtterlyNord";
			iconTheme = "breeze-dark";
			cursor = {
				theme = "Nordzy-cursors-white";
				size = 24;
			};
		};

		panels = [
			{
				location = "bottom";
				screen = 0;  # adjust once we confirm which screen index is your "other" monitor
				widgets = [
					"org.kde.plasma.kickoff"
					{
						name = "org.kde.plasma.icontasks";
						config = {
							General = {
								launchers = "applications:org.kde.dolphin.desktop,applications:firefox.desktop";
							};
						};
					}
					"org.kde.plasma.marginsseparator"
					{
						name = "org.kde.plasma.systemtray";
						config = {
							General = {
								extraItems = "org.kde.plasma.networkmanagement";
								hiddenItems = "org.kde.plasma.clipboard,org.kde.plasma.notifications,org.kde.plasma.battery,org.kde.plasma.mediacontroller";
							};
						};
					}
					"org.kde.plasma.digitalclock"
				];
			}
			{
				location = "bottom";
				screen = 1;
				widgets = [
					"org.kde.plasma.panelspacer"
					"org.kde.plasma.digitalclock"
				];
			}
		];

		# Keyboard Shortcuts
		hotkeys.commands."launch-ghostty" = {
			name = "Launch Ghostty";
			key = "Meta+Return";
			command = "ghostty";
		};
	};

	#QT Configuration
	qt = {
		enable = true;
		style.name = "breeze";
		platformTheme.name = "kde";
	};

	# Ghostty Configuration
	programs.ghostty = {
		enable = true;
		settings = {
      			theme = "Onenord";
      			font-family = "FiraCode Nerd Font";
			font-size = 12;
		};
	};
}
