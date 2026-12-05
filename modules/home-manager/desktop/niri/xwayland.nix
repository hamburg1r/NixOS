{...}: {
  config.dendritic.home.desktops.niri = [
    (
      {
        config,
        inputs,
        pkgs,
        lib,
        ...
      }: lib.mkIf config.desktop.apps.niri.enable {
        programs.niri.settings.xwayland-satellite = {
          enable = lib.mkDefault true;
          path = lib.mkDefault (lib.getExe inputs.niri.packages.${pkgs.stdenv.hostPlatform.system}.xwayland-satellite-unstable);
        };
      }
    )
  ];
}
