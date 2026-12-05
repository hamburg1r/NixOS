{...}: {
  config.dendritic.home.hamburgir = [
    (
      {config, lib, ...}: {
        wayland.windowManager.hyprland.settings.monitor =
          lib.mkIf config.desktop.apps.hyprland.enable ["eDP-1, 1920x1080, 0x0,1"];
        programs.niri.settings.outputs = lib.mkIf config.desktop.apps.niri.enable {
          "eDP-1".scale = 1.0;
        };
        # nixpkgs.overlays = [
        # 	inputs.eww.overlays.default
        # 	inputs.rust-overlay.overlays.default
        # ];

        programs = {
          ashell = {
            enable = false;
            settings = {};
          };
        };
      }
    )
  ];
}
