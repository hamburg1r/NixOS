{...}: {
  config.dendritic.home.desktops.niri = [
    (
      {config, lib, ...}: lib.mkIf config.desktop.apps.niri.enable {
        programs.niri.settings.layout = {
          empty-workspace-above-first = lib.mkDefault true;
          gaps = lib.mkDefault 10;
          struts = {
            left = lib.mkDefault 10;
            right = lib.mkDefault 10;
            bottom = lib.mkDefault 0;
            top = lib.mkDefault 0;
          };
        };
      }
    )
  ];
}
