{...}: {
  config.dendritic.home.common = [
    (
      {
        pkgs,
        outputs,
        ...
      }: {
        imports = [
          (outputs.lib.mkProgram pkgs "opencode" {
            name = "opencode";
          })
        ];

        # 3.0.9 requires OpenCode 2.4.3; nixpkgs currently provides 2.4.1.
        # programs.opencode.settings.plugins = ["oh-my-opencode-slim@3.0.8"];
      }
    )
  ];
}
