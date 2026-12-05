{...}: {
  config.dendritic.home.common = [
    (
      {lib, pkgs, ...}: {
        wallpaper = {
          desktop = {
            dir = lib.mkDefault "sekiro";
            file = lib.mkDefault "WolfLookingAtACastle.jpg";
          };
          hyprland = {
            blur.enabled = lib.mkDefault true;
          };
        };
        # stylix = {
        # 	enable = false;
        # 	polarity = lib.mkDefault "dark";
        # 	base16Scheme = "${pkgs.base16-schemes}/share/themes/catppuccin-mocha.yaml";
        # 	cursor = {
        # 		name = "catppuccin-mocha-blue-cursors";
        # 		package = pkgs.catppuccin-cursors.mochaBlue;
        # 		# size = 24;
        # 	};
        #
        # 	fonts = {
        # 		monospace = {
        # 			name = "FiraCode Nerd Font Mono";
        # 			package = pkgs.nerd-fonts.fira-code;
        # 		};
        # 		sansSerif = {
        # 			name = "Fira Sans Light";
        # 			# name = "Fira Sans Book";
        # 			package = pkgs.fira;
        # 		};
        # 		serif = {
        # 			name = "Roboto Slab Light";
        # 			# name = "Roboto Slab Regular";
        # 			package = pkgs.roboto-slab;
        # 		};
        # 		sizes = {
        # 			#defaults
        # 			applications = 12;
        # 			desktop = 10;
        # 			popups = 10;
        #
        # 			terminal = 12;
        # 		};
        # 	};
        #
        # 	image = config.wallpaper.desktop.output;
        #
        # 	opacity = {
        # 		#defaults
        # 		desktop = 1.0;
        # 		popups = 1.0;
        #
        # 		terminal = 0.8;
        # 	};
        # 	targets = {
        # 		fzf.enable = false;
        # 	};
        # };

        userTheme.cursors = {
          name = lib.mkDefault "catppuccin-mocha-blue-cursors";
          package = lib.mkDefault pkgs.catppuccin-cursors.mochaBlue;
          size = lib.mkDefault 24;
        };

        theme.enable = lib.mkDefault true;
      }
    )
  ];
}
