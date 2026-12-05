{...}: {
  config.dendritic.nixos.toaster = [
    (
      {
        config,
        pkgs,
        ...
      }: let
        dataDir = "/mnt/other/homesync";
        liveKdbxSecrets = "${dataDir}/kdbx_secrets.json";
        seedSecret = "hosts/toaster/homesync/kdbx_secrets.json";
        seededKdbxSecrets = config.sops.secrets.${seedSecret}.path;
      in {
        sops.secrets.${seedSecret} = {
          sopsFile = ../../secrets/hosts/toaster/homesync/kdbx_secrets.json;
          format = "binary";
          owner = "ham";
          group = "users";
          mode = "0600";
        };

        services.homesync = {
          enable = true;
          host = "192.168.1.8";
          dataDir = dataDir;
          configPath = "/home/ham/.config/homesync/config.toml";
          kdbxSecretsPath = liveKdbxSecrets;
          user = "ham";
          group = "users";
          createUser = false;
          protectHome = false;
        };

        # Seed encrypted bootstrap → data dir once. Never clobber runtime API updates.
        systemd.services.homesync-seed-kdbx-secrets = {
          description = "Seed homesync kdbx secrets into data dir if missing";
          wantedBy = ["multi-user.target"];
          before = ["homesync.service"];
          after = [
            "local-fs.target"
            "sops-nix.service"
            "mnt-other.mount"
          ];
          wants = ["sops-nix.service"];
          requires = ["mnt-other.mount"];
          unitConfig.ConditionPathIsMountPoint = "/mnt/other";
          serviceConfig = {
            Type = "oneshot";
            RemainAfterExit = true;
            ExecStart = pkgs.writeShellScript "homesync-seed-kdbx-secrets" ''
              set -eu
              dest=${pkgs.lib.escapeShellArg liveKdbxSecrets}
              src=${pkgs.lib.escapeShellArg seededKdbxSecrets}
              if [ ! -e "$dest" ]; then
              	install -D -m 0600 -o ham -g users "$src" "$dest"
              fi
            '';
          };
        };

        systemd.services.homesync = {
          after = ["homesync-seed-kdbx-secrets.service" "mnt-other.mount" "network-online.target"];
          wants = ["network-online.target"];
          requires = ["homesync-seed-kdbx-secrets.service" "mnt-other.mount"];
          unitConfig.ConditionPathIsMountPoint = "/mnt/other";
          serviceConfig.ReadWritePaths = [dataDir];
        };
        systemd.services.homesync-index = {
          after = ["mnt-other.mount"];
          requires = ["mnt-other.mount"];
          unitConfig.ConditionPathIsMountPoint = "/mnt/other";
          serviceConfig.ReadWritePaths = [dataDir];
        };
      }
    )
  ];
}
