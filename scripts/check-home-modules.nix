let
  flake = builtins.getFlake (toString ../.);
  ham = flake.homeConfigurations.ham;
  hamburgir = flake.homeConfigurations.hamburgir;
  evaluate = home: module: (home.extendModules {modules = [module];}).config;

  noOpenCode = evaluate hamburgir {desktop.features.ai.opencode.enable = false;};
  noAI = evaluate ham ({lib, ...}: {desktop.features.ai.enable = lib.mkForce false;});
  cursor = evaluate hamburgir {desktop.features.ai.cursor.enable = true;};
  legacyCursor = evaluate hamburgir {desktop.apps.cursor.enable = true;};
  legacyNoOpenCode = evaluate hamburgir {desktop.apps.opencode.enable = false;};
  directOpenCode = evaluate ham ({lib, ...}: {
    desktop.features.ai.enable = lib.mkForce false;
    programs.opencode.enable = true;
  });
  overrides = evaluate ham {
    programs.opencode.settings.mcp.servers.rea.disabled = true;
    programs.git.settings.user.email = "other@example.org";
    userTheme.cursors.size = 32;
    desktop.apps.firefox.enable = false;
    programs.niri.settings.input.touchpad.drag-lock = false;
  };
  desktopOverrides = evaluate hamburgir {
    wayland.windowManager.hyprland.settings.general.gaps_in = 37;
    desktop.hyprland.layoutName = "master";
  };
  noDesktops = evaluate hamburgir ({lib, ...}: {
    desktop.apps.niri.enable = lib.mkForce false;
    desktop.apps.hyprland.enable = lib.mkForce false;
  });
  alternateDesktops = evaluate ham {
    desktop.apps.i3.enable = true;
    desktop.apps.sway.enable = true;
  };
in
  assert !noOpenCode.programs.opencode.enable;
  assert noOpenCode.programs.opencode.settings == {};
  assert !(noOpenCode.xdg.configFile ? "opencode/opencode.json");
  assert !noAI.programs.opencode.enable;
  assert noAI.programs.opencode.settings == {};
  assert cursor.desktop.apps.cursor.enable;
  assert cursor.desktop.apps.cursor.package.name != "";
  assert legacyCursor.desktop.apps.cursor.enable;
  assert !legacyNoOpenCode.programs.opencode.enable;
  assert legacyNoOpenCode.home.activationPackage.drvPath != "";
  assert directOpenCode.programs.opencode.settings.mcp.servers ? context7;
  assert overrides.programs.opencode.settings.mcp.servers.rea.disabled;
  assert overrides.programs.git.settings.user.email == "other@example.org";
  assert overrides.userTheme.cursors.size == 32;
  assert !overrides.desktop.apps.firefox.enable;
  assert !overrides.programs.niri.settings.input.touchpad.drag-lock;
  assert desktopOverrides.wayland.windowManager.hyprland.settings.general.gaps_in == 37;
  assert desktopOverrides.wayland.windowManager.hyprland.settings.general.layout == "master";
  assert !noDesktops.programs.niri.enable;
  assert !noDesktops.wayland.windowManager.hyprland.enable;
  assert alternateDesktops.xsession.windowManager.i3.enable;
  assert alternateDesktops.wayland.windowManager.sway.enable;
  assert alternateDesktops.home.activationPackage.drvPath != "";
  assert ham.config.programs.opencode.settings.mcp.servers ? context7;
  assert hamburgir.config.programs.opencode.settings.mcp.servers ? rea;
  assert ham.activationPackage.drvPath != "";
  assert hamburgir.activationPackage.drvPath != "";
    true
