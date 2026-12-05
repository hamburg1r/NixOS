{...}: {
  config.dendritic.home.common = [
    (
      {
        lib,
        pkgs,
        outputs,
        ...
      }: {
        imports = [
          (outputs.lib.mkHome pkgs {
            name = "xwaylandvideobridge";
            pkg = ["stable" "kdePackages" "xwaylandvideobridge"];
            description = "xwaylandvideobridge (must be running for Hyprland's XWayland video bridge rules)";
          })
        ];

      }
    )
  ];
}
