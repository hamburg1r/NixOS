# Offload builds to microwave. The matching SSH authorization lives in
# hosts/microwave/remote-builder.nix.
{...}: {
  config.dendritic.nixos.toaster = [
    (
      {
        ...
      }: {
        nix = {
          distributedBuilds = true;

          buildMachines = [
            {
              hostName = "192.168.1.110";
              protocol = "ssh-ng";
              sshUser = "root";
              # Avoid the stale /etc/ssh/ssh_host_ed25519_key.pub companion.
              sshKey = "/run/secrets/hosts/toaster/ssh/ssh_host_ed25519_key";
              system = "x86_64-linux";
              maxJobs = 2;
              speedFactor = 4;
              supportedFeatures = [
                "nixos-test"
                "benchmark"
                "big-parallel"
                "kvm"
              ];
              # sudo ssh-keygen -y -f /etc/ssh/ssh_host_ed25519_key | base64 -w0
              publicHostKey = "c3NoLWVkMjU1MTkgQUFBQUMzTnphQzFsWkRJMU5URTVBQUFBSUNpb1Ywb3dBS0M1ZHdldXVvVm1PK2ZmeEF5ckg4eUJmbUl2ZGxTbTVqNFMgcm9vdEBtaWNyb3dhdmUK";
            }
          ];

          # Let microwave fetch dependencies from the binary caches instead of
          # copying every input closure from toaster.
          settings = {
            # Leave RAM for the desktop on this 8-thread, 8 GiB laptop.
            max-jobs = 1;
            cores = 8;
            builders-use-substitutes = true;
          };
        };
      }
    )
  ];
}
