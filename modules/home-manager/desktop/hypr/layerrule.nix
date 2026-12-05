{...}: {
  config.dendritic.home.desktops.hypr = [
    (
      {config, lib, ...}: lib.mkIf config.desktop.apps.hyprland.enable {
        wayland.windowManager.hyprland.settings = {
          # Currently broken also unused
          layerrule = [
            # "blur, rofi"
            # "xray 1, rofi"
          ];
        };
      }
    )
  ];
}
