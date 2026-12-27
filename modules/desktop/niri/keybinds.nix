_: {
  flake.nixosModules.desktop = {pkgs, ...}: let
    noctalia = ["noctalia" "msg"];
  in {
    home-manager.sharedModules = [
      {
        programs.niri.settings.binds = {
          "Mod+Return" = {
            action.spawn = ["${pkgs.ghostty}/bin/ghostty" "+new-window"];
            hotkey-overlay.title = "Launch Terminal";
          };
          "Alt+Space" = {
            #  action.spawn = noctalia ++ ["panel-toggle" "launcher"];
            action.spawn = ["vicinae" "toggle"];
            hotkey-overlay.title = "Toggle App Launcher";
          };
          "Mod+Escape" = {
            action.spawn = ["${pkgs.swaylock}/bin/swaylock" "-fk"];
            hotkey-overlay.title = "Lock Screen";
          };
          "Mod+N" = {
            action.spawn = ["${pkgs.ghostty}/bin/ghostty" "--font-size=12" "--command=yazi"];
            hotkey-overlay.title = "Launch File Explorer";
          };

          "XF86Display" = {
            action.spawn = ["${pkgs.wdisplays}/bin/wdisplays"];
            hotkey-overlay.title = "Launch Display Manager";
          };

          # Focus Windows
          "Mod+Left".action.focus-column-left = [];
          "Mod+Down".action.focus-window-down = [];
          "Mod+Up".action.focus-window-up = [];
          "Mod+Right".action.focus-column-right = [];
          "Mod+H".action.focus-column-left = [];
          "Mod+J".action.focus-window-down = [];
          "Mod+K".action.focus-window-up = [];
          "Mod+L".action.focus-column-right = [];

          "Mod+Shift+Left".action.move-column-left = [];
          "Mod+Shift+Down".action.move-window-down = [];
          "Mod+Shift+Up".action.move-window-up = [];
          "Mod+Shift+Right".action.move-column-right = [];
          "Mod+Shift+H".action.move-column-left = [];
          "Mod+Shift+J".action.move-window-down = [];
          "Mod+Shift+K".action.move-window-up = [];
          "Mod+Shift+L".action.move-column-right = [];

          "Mod+O".action.toggle-overview = [];
          "Mod+Shift+Q".action.close-window = [];
          "Mod+W".action.toggle-column-tabbed-display = [];

          "Mod+Shift+P".action.power-off-monitors = [];
          "Mod+F".action.maximize-column = [];
          "Mod+Shift+F".action.fullscreen-window = [];
          "Mod+BracketLeft".action.consume-or-expel-window-left = [];
          "Mod+BracketRight".action.consume-or-expel-window-right = [];
          "Mod+Shift+Slash".action.show-hotkey-overlay = [];

          "Mod+1".action.focus-workspace = "01/TRM";
          "Mod+2".action.focus-workspace = "02/BWR";
          "Mod+3".action.focus-workspace = "03/CHR";
          "Mod+4".action.focus-workspace = "04/SSH";
          "Mod+5".action.focus-workspace = "05";
          "Mod+6".action.focus-workspace = "06";
          "Mod+7".action.focus-workspace = "07";
          "Mod+8".action.focus-workspace = "08/PKM";
          "Mod+9".action.focus-workspace = "09/PUB";
          "Mod+0".action.focus-workspace = "10/SYS";

          "Mod+Shift+1".action.move-column-to-workspace = "01/TRM";
          "Mod+Shift+2".action.move-column-to-workspace = "02/BWR";
          "Mod+Shift+3".action.move-column-to-workspace = "03/CHR";
          "Mod+Shift+4".action.move-column-to-workspace = "04/SSH";
          "Mod+Shift+5".action.move-column-to-workspace = "05";
          "Mod+Shift+6".action.move-column-to-workspace = "06";
          "Mod+Shift+7".action.move-column-to-workspace = "07";
          "Mod+Shift+8".action.move-column-to-workspace = "08/PKM";
          "Mod+Shift+9".action.move-column-to-workspace = "09/PUB";
          "Mod+Shift+0".action.move-column-to-workspace = "10/SYS";

          # "Alt+Ctrl+V".action.spawn = noctalia ++ ["panel-toggle" "clipboard"];
          "Alt+Ctrl+V".action.spawn = ["vicinae" "vicinae://launch/clipboard/history"];
          "Mod+Shift+E" = {
            action.spawn = noctalia ++ ["panel-toggle" "session"];
            hotkey-overlay.title = "Launch Power Menu";
          };
          "Mod+XF86NotificationCenter".action.spawn = noctalia ++ ["panel-toggle" "control-center"]; # E14
          "Mod+XF86LinkPhone".action.spawn = noctalia ++ ["panel-toggle" "control-center"]; # T14

          # Notifications TODO: Move to ../notifications.nix file
          "XF86NotificationCenter".action.spawn = noctalia ++ ["panel-toggle" "control-center" "notifications"]; # E14
          "XF86LinkPhone".action.spawn = noctalia ++ ["panel-toggle" "control-center" "notifications"]; # T14
          "XF86Favorites".action.spawn = noctalia ++ ["notifications-dnd-toggle"];
          "Mod+XF86Favorites".action.spawn = noctalia ++ ["notification-clear-history"];

          # Screenshots
          "Print".action.spawn = noctalia ++ ["screenshot-fullscreen" "pick"];
          "XF86SelectiveScreenshot".action.spawn = noctalia ++ ["screenshot-region"]; # T14
        };
      }
    ];
  };
}
