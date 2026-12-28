{inputs, ...}: {
  flake.nixosModules.desktop = _: {
    imports = [inputs.vicinae.nixosModules.default];
  };

  flake.homeModules.vicinae = _: {
    imports = [inputs.vicinae.homeManagerModules.default];

    config = {
      programs.vicinae = {
        enable = true;
        systemd = {
          enable = true;
          autoStart = true;
        };
        settings = {
          escape_key_behavior = "close_window";
          pop_to_root_on_close = false;
          pop_to_root_timeout = 15;
          encrypt_sensitive_data = true;
          keybinding = "vim";
          launcher_window = {
            compact_mode.enabled = true;
          };
          telemetry.system_info = false;
          font = {
            normal = {
              size = 9;
              family = "JetBrainsMono Nerd Font";
            };
          };

          tray.enabled = false;
          providers = {
            browser-extension.enabled = false;
            developer.enabled = false;
            dictation.enable = false;
            notes.enabled = false;
            system.enabled = false;
            theme.enabled = false;
            wm.enabled = false;
          };
        };
      };
    };
  };
}
