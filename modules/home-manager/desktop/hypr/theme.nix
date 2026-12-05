{...}: {
  config.dendritic.home.desktops.hypr = [
    (
      {
        config,
        lib,
        ...
      }: let
        cfg = config.wallpaper.hyprland;
      in lib.mkIf config.desktop.apps.hyprland.enable {
        wayland.windowManager.hyprland.settings = {
          general = {
            gaps_in = lib.mkDefault cfg.gaps.in';
            gaps_out = lib.mkDefault cfg.gaps.out;
            gaps_workspaces = lib.mkDefault cfg.gaps.workspaces;
          };
          decoration = {
            inherit (cfg) rounding;
            # active_opacity = cfg.opacity.active;
            # inactive_opacity = cfg.opacity.inactive;
            # fullscreen_opacity = 1.0;
            dim_inactive = cfg.dim.enable;
            dim_strength = cfg.dim.strength;
            dim_special = cfg.dim.special;
            dim_around = cfg.dim.around;

            blur = let
              cfg' = cfg.blur;
            in {
              inherit
                (cfg')
                enabled
                size
                passes
                noise
                contrast
                brightness
                vibrancy
                vibrancy_darkness
                ;
              # ignore_opacity = false;
              xray = false;
              special = false;
              popups = false;
            };
          };
          animations = {
            enabled = true;
            # first_launch_animation = true;
          };
        };
      }
    )
  ];
}
