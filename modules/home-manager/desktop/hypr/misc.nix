{...}: {
  config.dendritic.home.desktops.hypr = [
    (
      {config, lib, ...}: lib.mkIf config.desktop.apps.hyprland.enable {
        wayland.windowManager.hyprland = {
          extraConfig = ''
            submap = specialWorkspaces
            bind = , e, togglespecialworkspace, easyeffects
            bind = , e, submap, reset
            bind = , t, togglespecialworkspace, terminal
            bind = , t, submap, reset
            bind = , escape, submap, reset
            submap = reset
          '';
          settings = {
            misc = {
              disable_hyprland_logo = true;
              disable_splash_rendering = true;
              # force_hypr_chan = false;
              force_default_wallpaper = 0;
            };
            binds = {
              workspace_back_and_forth = true;
            };
            env = [
              "NIXOS_OZONE_WL,1"
              "ELECTRON_OZONE_PLATFORM_HINT,auto"
            ];
          };
        };
      }
    )
  ];
}
