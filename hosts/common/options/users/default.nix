{
  pkgs,
  users,
  lib,
  config,
  ...
}:
with lib;
let
  cfg = config.modules.hosts.common.users;
in {
  options.modules.hosts.common.users = {
    defaultShell = mkOption {
      type = types.str;
      default = "zsh";
      description = mkDoc ''
        Default shell for users
      '';
    };
  };

  config.users = {
    # NOTE: REQUIRED: for initialHashedPassword
    mutableUsers = false;
    users =
      builtins.mapAttrs
      (
        _: user-attr: {
          inherit (user-attr) isNormalUser description extraGroups initialHashedPassword createHome;
          shell = pkgs.${cfg.defaultShell};
        }
      )
      users;
  };
}
