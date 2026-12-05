{...}: {
  config.dendritic.home.hamburgir = [
    (
      {features, ...}: {
        desktop.features.ai = {
          enable = true;
          antigravity-cli.enable = true;
          antigravity-ide.enable = true;
        };

        desktop.apps = {
          alsa-utils.enable = true;
          ani-cli.enable = true;
          aria2.enable = true;
          awww.enable = true;
          bashmount.enable = true;
          broot.enable = true;
          crosspipe.enable = true;
          discord.enable = true;
          faugus-launcher.enable = features.gaming or true;
          fzf.enable = true;
          gamescope.enable = features.gaming or true;
          ghostty.enable = true;
          homesync.enable = true;
          hyprland.enable = true;
          idea.enable = true;
          keepassxc.enable = true;
          lf.enable = true;
          mpv.enable = true;
          niri.enable = true;
          nixvim.enable = true;
          obsidian.enable = true;
          pamixer.enable = true;
          peazip.enable = true;
          playerctl.enable = true;
          qbittorrent.enable = true;
          rofi.enable = true;
          slurp.enable = true;
          sshfs.enable = true;
          steam.enable = features.gaming or true;
          steam-run.enable = features.gaming or true;
          swappy.enable = true;
          taskwarrior.enable = true;
          vesktop.enable = true;
          wayshot.enable = true;
          xwaylandvideobridge.enable = true;
          zathura.enable = true;
        };
      }
    )
  ];
}
