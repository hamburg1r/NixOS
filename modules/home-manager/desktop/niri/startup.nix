{...}: {
  config.dendritic.home.desktops.niri = [
    (
      {
        config,
        lib,
        ...
      }: lib.mkIf config.desktop.apps.niri.enable {
        programs.niri.settings.spawn-at-startup = lib.optionals config.programs.ignis-desktop.enable [
          {argv = ["ignis-desktop"];}
        ];
      }
    )
  ];
}
