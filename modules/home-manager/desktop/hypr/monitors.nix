{...}: {
  config.dendritic.home.desktops.hypr = [
    (
      {config, lib, ...}: lib.mkIf config.desktop.apps.hyprland.enable {
        wayland.windowManager.hyprland.settings = {
          monitor = [
            ",preferred,auto,1"
          ];
        };
      }
    )
  ];
}
