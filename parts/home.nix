{
  inputs,
  config,
  ...
}: let
  mkHome = name: extraModules:
    inputs.home-manager.lib.homeManagerConfiguration {
      pkgs = inputs.nixpkgs.legacyPackages.x86_64-linux;
      extraSpecialArgs = {
        inherit inputs;
        outputs = {
          overlays = config.dendritic.overlays;
          lib = config.dendritic.lib;
        };
        features = config.dendritic.features.${name} or {};
      };
      modules =
        [
          inputs.wallpapers.homeManagerModules.default
          inputs.ignis-config.homeManagerModules.default
          inputs.niri.homeModules.niri
        ]
        ++ extraModules
        ++ config.dendritic.home.common
        ++ builtins.concatLists (builtins.attrValues config.dendritic.home.desktops)
        ++ config.dendritic.home.${name};
    };
in {
  flake.homeConfigurations = {
    hamburgir = mkHome "hamburgir" [inputs.sops-nix.homeManagerModules.sops];
    ham = mkHome "ham" [];
  };
}
