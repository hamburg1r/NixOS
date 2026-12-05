{...}: {
  config.dendritic.home.desktops.niri = [
    (
      {config, lib, ...}: lib.mkIf config.desktop.apps.niri.enable {
        programs.niri.settings = {
          prefer-no-csd = lib.mkDefault true;
        };
      }
    )
  ];
}
