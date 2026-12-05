{...}: {
  config.dendritic.nixos.microwave = [
    (
      {...}: {
        # Firmware update mode may use a different product ID.
        services.udev.extraRules = ''
          SUBSYSTEM=="hidraw", ATTRS{idVendor}=="2dc8", TAG+="uaccess"
        '';
      }
    )
  ];
}
