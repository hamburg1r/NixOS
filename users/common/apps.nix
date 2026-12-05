{...}: {
  config.dendritic.home.common = [
    (
      {lib, ...}: {
        desktop.apps = {
          cliphist.enable = lib.mkDefault true;
          firefox.enable = lib.mkDefault true;
          google-chrome.enable = lib.mkDefault true;
          nemo.enable = lib.mkDefault true;
          nh.enable = lib.mkDefault true;
          pear-desktop.enable = lib.mkDefault true;
          ristretto.enable = lib.mkDefault true;
          wl-clipboard.enable = lib.mkDefault true;
        };

        programs.keepassxc = {
          enable = lib.mkDefault true;
          settings.Browser = {
            Enabled = lib.mkDefault true;
            UpdateBinaryPath = lib.mkDefault false;
          };
        };
      }
    )
  ];
}
