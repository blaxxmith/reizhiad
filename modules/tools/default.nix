{self, ...}: {
  flake.nixosModules.tools = {
    config,
    lib,
    ...
  }: let
    cfg = config.forgeOS.tools;
  in {
    options.forgeOS.tools = {
      enable = lib.mkEnableOption "Tools and Utilities module";
    };

    config = lib.mkMerge [
      (lib.mkIf cfg.enable {
        home-manager.sharedModules = [self.homeModules.tools];

        forgeOS.tools = {
          git.enable = true;
          ssh.enable = lib.mkDefault true;
        };
      })
    ];
  };
}
