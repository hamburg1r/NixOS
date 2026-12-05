{...}: {
  config.dendritic.home.hamburgir = [
    (
      {
        pkgs,
        outputs,
        lib,
        inputs,
        ...
      }: let
        btfsHook = pkgs.stdenvNoCC.mkDerivation {
          pname = "mpv-btfs-hook";
          version = "2023-08-06";
          src = inputs.mpv-btfs-hook;
          patches = [./btfs-hook-magnet.patch];
          installPhase = ''
            install -Dm644 btfs-hook.lua "$out/share/mpv/scripts/btfs-hook.lua"
          '';
          passthru.scriptName = "btfs-hook.lua";
        };
      in {
        imports =
          map (outputs.lib.mkHome pkgs) [
            {name = "crosspipe";}
            {name = "qbittorrent";}
            {name = "peazip";}
            {name = "alsa-utils";}
            {name = "ani-cli";}
            {
              name = "pamixer";
              pkg = ["stable" "pamixer"];
            }
            {name = "playerctl";}
          ]
          ++ [
            (outputs.lib.mkApp pkgs {
              name = "mpv";
              description = "mpv, a media player";
              install = cfg: {
                home.packages = [pkgs.btfs pkgs.fuse];
                programs.mpv = {
                  enable = true;
                  bindings = {
                    LEFT = "seek -5";
                    RIGHT = "seek 5";
                  };
                  config = {
                    target-colorspace-hint = "no";
                  };
                  scripts = [pkgs.mpvScripts.mpris btfsHook];
                  extraMakeWrapperArgs = [
                    "--prefix"
                    "PATH"
                    ":"
                    (lib.makeBinPath (with pkgs; [btfs fuse util-linux findutils coreutils]))
                  ];
                };
              };
            })
          ];
      }
    )
  ];
}
