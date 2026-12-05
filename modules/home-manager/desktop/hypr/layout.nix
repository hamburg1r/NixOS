{...}: {
  config.dendritic.home.desktops.hypr = [
    (
      {
        config,
        lib,
        ...
      }: {
        options.desktop.hyprland.layoutName = lib.mkOption {
          type = lib.types.enum ["dwindle" "master" "hy3"];
          default = "dwindle";
          description = "Name of the layout manager for Hyprland.";
        };

        config = lib.mkIf config.desktop.apps.hyprland.enable {
          wayland.windowManager.hyprland.settings.general.layout = config.desktop.hyprland.layoutName;
        };
      }
    )
  ];
}
