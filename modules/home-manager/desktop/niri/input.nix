{...}: {
  config.dendritic.home.desktops.niri = [
    (
      {config, lib, ...}: lib.mkIf config.desktop.apps.niri.enable {
        programs.niri.settings.input = {
          touchpad = {
            drag-lock = lib.mkDefault true;
          };
          warp-mouse-to-focus.enable = lib.mkDefault true;
          focus-follows-mouse.enable = lib.mkDefault true;
          workspace-auto-back-and-forth = lib.mkDefault true;
        };
      }
    )
  ];
}
