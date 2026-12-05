{...}: {
  config.dendritic.home.common = [
    (
      {
        pkgs,
        outputs,
        ...
      }: {
        imports = map (outputs.lib.mkHome pkgs) [
          {name = "gamescope";}
          {name = "faugus-launcher";}
          {name = "steam";}
          {name = "steam-run";}
        ];
      }
    )
  ];
}
