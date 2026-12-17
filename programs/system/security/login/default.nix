{
  pkgs,
  lib,
  config,
  ...
}:
with lib;
let
  cfg = config.modules.programs.security.login;
in {
  options.modules.programs.security.login = {enable = mkEnableOption "login";};

  config = mkIf cfg.enable {
    environment.shells = with pkgs; [zsh];
  };
}
