{...}: {
  config.dendritic.nixos.toaster = [
    (
      {...}: {
        boot = {
          tmp = {
            cleanOnBoot = true;
            useTmpfs = true;
            # tmpfsSize = "30%";
          };
          supportedFilesystems = ["ext4" "fat32" "ntfs" "vfat"];
        };

        # Boots from the HDD (SATA, ext4); the NVMe SSD moves to microwave.
        fileSystems."/" = {
          device = "/dev/disk/by-label/NixOs";
          fsType = "ext4";
        };

        # fileSystems."/home" = {
        #   device = "/dev/disk/by-label/Home";
        #   fsType = "ext4";
        # };

        fileSystems."/boot/efi" = {
          device = "/dev/disk/by-label/EFI";
          fsType = "vfat";
        };

#        fileSystems."/mnt/games" = {
#          device = "/dev/disk/by-label/games";
#          fsType = "ext4";
#        };
#
        fileSystems."/mnt/other" = {
          device = "/dev/disk/by-uuid/4545627b-bf85-4556-8d34-239e9301f743";
          fsType = "ext4";
          options = ["nofail"];
        };

        swapDevices = [
          {
            device = "/dev/disk/by-label/Swap";
            priority = 60;
            size = null;
          }
        ];
      }
    )
  ];
}
