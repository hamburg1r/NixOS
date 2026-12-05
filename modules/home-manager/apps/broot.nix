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
          (outputs.lib.mkProgram pkgs "broot" {
            name = "broot";
            description = "broot, a tree view filesystem navigator";
            enable = true;
          })
        ];

      }
    )
  ];
}
