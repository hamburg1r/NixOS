{...}: {
  config.dendritic.home.desktops.hypr = [
    (
      {config, lib, ...}: lib.mkIf config.desktop.apps.hyprland.enable {
        wayland.windowManager.hyprland.settings.general.snap = {
          enabled = true;
          # window_gap = 10;
          # monitor_gap = 10;
          border_overlap = true;
        };
      }
    )
  ];
}
