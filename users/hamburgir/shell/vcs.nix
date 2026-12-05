{...}: {
  config.dendritic.home.common = [
    (
      {lib, pkgs, ...}: {
        programs = {
          git = {
            lfs.enable = lib.mkDefault true;
            settings = {
              user.name = lib.mkDefault "Hamburgir";
              user.email = lib.mkDefault "shantnuprofid@gmail.com";
            };
          };
          lazygit = {
            settings = {
              git.diffRenderers = [
                {
                  command = "${pkgs.delta}/bin/delta --dark --paging=never --line-numbers --hyperlinks --hyperlinks-file-link-format=\"lazygit-edit://{path}:{line}\"";
                }
              ];
            };
          };
        };
      }
    )
  ];
}
