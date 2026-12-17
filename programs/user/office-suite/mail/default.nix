{
  pkgs,
  lib,
  config,
  ...
}:
with lib;
let
  cfg = config.modules.programs.office-suite.mail;
in {
  options.modules.programs.office-suite.mail = {enable = mkEnableOption "mail";};

  config = mkIf cfg.enable {
    home.packages = [
      pkgs.evolution
    ];
  };
}
