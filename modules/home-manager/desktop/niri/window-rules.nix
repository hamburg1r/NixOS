{...}: {
  config.dendritic.home.desktops.niri = [
    (
      {config, lib, ...}: lib.mkIf config.desktop.apps.niri.enable {
        programs.niri.settings = {
          includes = [./nightreign.kdl];

          window-rules = [
            {
              matches = [
                {
                  app-id = "^firefox$";
                  title = "^Picture-in-Picture$";
                }
              ];
              open-floating = true;
            }
          ];
        };
      }
    )
  ];
}
