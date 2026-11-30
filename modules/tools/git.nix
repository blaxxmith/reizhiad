_: {
  flake.nixosModules.tools = {
    config,
    lib,
    pkgs,
    ...
  }: let
    cfg = config.forgeOS.tools.git;
    enabledProfiles = lib.filterAttrs (_: profile: profile.enable) config.forgeOS.profiles;
  in {
    options.forgeOS.tools.git = {
      enable = lib.mkEnableOption "git, a powerful version control system";
      addAlias = lib.mkOption {
        type = lib.types.bool;
        default = true;
        description = "Use git command aliases";
      };
      addSSHConfig = lib.mkOption {
        type = lib.types.bool;
        default = config.forgeOS.tools.ssh.enable;
        description = "Auto add SSH configuration for GIT remotes";
      };
    };

    config = lib.mkIf cfg.enable {
      environment.systemPackages = with pkgs; [git difftastic];

      home-manager.users = lib.mapAttrs' (_: profile:
        lib.nameValuePair profile.user {
          programs = lib.mkMerge [
            (lib.mkIf cfg.addAlias {
              zsh.shellAliases.g = "git";
            })

            (lib.mkIf cfg.addSSHConfig {
              ssh.includes =
                lib.mapAttrsToList (
                  _: item: item.sshConfig
                )
                profile.extraGitAccounts;
            })

            {
              difftastic = {
                enable = true;
                git = {
                  enable = true;
                  mode = "both";
                };
                options = {
                  color = "always";
                  tab-width = "4";
                  display = "side-by-side-show-both";
                };
              };

              git = {
                enable = true;

                includes =
                  lib.mapAttrsToList (_: item: {
                    condition = "hasconfig:remote.*.url:${item.remote}:*/**";
                    path = item.gitConfig;
                  })
                  profile.extraGitAccounts;

                lfs.enable = true;
                signing.format = "ssh";

                settings = {
                  gpg.format = "ssh";
                  core = {
                    compression = 9;
                    whitespace = "error";
                  };
                  advices = {
                    addEmptyPathspec = false;
                    pushNonFastForward = false;
                    statusHints = false;
                  };
                  status = {
                    branch = true;
                    short = true;
                    showStash = true;
                    showUntrackedFiles = "all";
                  };
                  init.defaultBranch = "main";
                  color.ui = true;
                  commit.gpgSign = true;
                  tag.gpgSign = true;
                  push = {
                    autoSetupRemote = true;
                    default = "current";
                  };
                  pull.default = "current";

                  alias = {
                    a = "add";
                    aa = "add --all";
                    au = "add --update";
                    b = "branch";
                    bm = "branch -M main";
                    cm = "commit -m";
                    l = "log --all --oneline --graph --decorate";
                    ls = "ls-files";
                    t = "tag -a";
                    pft = "push --follow-tags";
                    pl = "pull";
                    st = "status";
                    sw = "switch";
                  };
                };

                ignores = [
                  "__pycache__/"
                  ".DS_Store"
                  ".env*"
                  "*.exe"
                  ".idea/"
                  ".vscode/"
                  "*.d"
                  "*.local"
                  "*.o"
                  "*.swp"
                  "dist/"
                  "node_modules/"
                  "secrets/"
                  "target/"
                  "*.out"
                  ".direnv/"
                ];
              };
            }
          ];
        })
      enabledProfiles;
    };
  };
}
