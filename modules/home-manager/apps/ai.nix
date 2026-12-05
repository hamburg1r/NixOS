{...}: {
  config.dendritic.home.common = [
    (
      {
        config,
        lib,
        outputs,
        pkgs,
        ...
      }: let
        cfg = config.desktop.features.ai;
      in {
        imports =
          [
            (outputs.lib.mkProgram pkgs "opencode" {name = "opencode";})
          ]
          ++ map (outputs.lib.mkHome pkgs) [
            {name = "antigravity-cli";}
            {name = "antigravity-ide";}
            {
              name = "cursor";
              pkg = "code-cursor";
            }
          ];

        options.desktop.features.ai = {
          enable = lib.mkEnableOption "the shared AI workflow";
          opencode.enable = lib.mkOption {
            type = lib.types.bool;
            default = cfg.enable;
            defaultText = lib.literalExpression "config.desktop.features.ai.enable";
            description = "Enable OpenCode with the shared AI configuration.";
          };
          antigravity-cli.enable = lib.mkEnableOption "the Antigravity CLI";
          antigravity-ide.enable = lib.mkEnableOption "the Antigravity IDE";
          cursor.enable = lib.mkEnableOption "the Cursor editor";
        };

        config = lib.mkMerge [
          {
            desktop.apps = {
              opencode.enable = lib.mkIf cfg.opencode.enable (lib.mkDefault true);
              antigravity-cli.enable = lib.mkIf cfg.antigravity-cli.enable (lib.mkDefault true);
              antigravity-ide.enable = lib.mkIf cfg.antigravity-ide.enable (lib.mkDefault true);
              cursor.enable = lib.mkIf cfg.cursor.enable (lib.mkDefault true);
            };
          }
          (lib.mkIf config.programs.opencode.enable {
            programs.opencode.settings.mcp.servers = {
              context7 = {
                type = lib.mkDefault "remote";
                url = lib.mkDefault "https://mcp.context7.com/mcp";
              };
              rea = {
                type = lib.mkDefault "local";
                command = lib.mkDefault ["${pkgs.rea}/bin/rea" "mcp"];
                disabled = lib.mkDefault false;
              };
            };
          })
        ];
      }
    )
  ];
}
