{...}: {
  config.dendritic.home.desktops.hypr = [
    (
      {config, lib, ...}: lib.mkIf config.desktop.apps.hyprland.enable {
        wayland.windowManager.hyprland.settings = {
          input = {
            kb_layout = "us,us,us";
            kb_variant = ",colemak,dvorak";
            # follow_mouse = 2; # or 1
            # mouse_refocus = true;
            numlock_by_default = false;
            touchpad = {
              natural_scroll = true;
              drag_lock = true;
              tap-and-drag = true;
            };
            sensitivity = "0.0";
          };
          gesture = [
            "3, horizontal, workspace"
          ];
          device = {
            name = "epic-mouse-v1";
            sensitivity = -0.5;
          };
        };
      }
    )
  ];
}
