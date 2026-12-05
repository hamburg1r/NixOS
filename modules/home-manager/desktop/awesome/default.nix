{...}: {
  config.dendritic.home.desktops.awesome = [
    (
      {config, lib, pkgs, ...}: lib.mkIf config.xsession.windowManager.awesome.enable {
        xsession.windowManager.awesome = {
          luaModules = with pkgs.luaPackages; [
            luarocks
            luadbi-mysql
            lgi
          ];
        };
      }
    )
  ];
}
