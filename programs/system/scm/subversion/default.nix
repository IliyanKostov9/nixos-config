{
  pkgs,
  lib,
  config,
  ...
}:
with lib;
let
  cfg = config.modules.programs.scm.subversion;
in {
  options.modules.programs.scm.subversion = {enable = mkEnableOption "subversion";};

  config = mkIf cfg.enable {
    environment.systemPackages = [
      pkgs.subversion
    ];
  };
}
