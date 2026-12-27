_: {
  flake.homeModules.tools = {
    config,
    lib,
    ...
  }: let
    cfg = config.govelTY.tools.tealdeer;
  in {
    options.govelTY.tools.tealdeer.enable = lib.mkEnableOption "`tealdeer`, a Rust implementation of tldr for synthetic man";

    config = lib.mkIf cfg.enable {
      programs.tealdeer = {
        enable = true;
        settings = {
          display = {
            use_pager = true;
            show_title = true;
          };

          updates = {
            auto_update = true;
            auto_update_interval_hours = 24;
          };
        };
      };
    };
  };
}
