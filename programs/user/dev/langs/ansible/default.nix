{
  pkgs,
  lib,
  config,
  ...
}:
with lib;
let
  cfg = config.modules.programs.dev.langs.ansible;
in {
  options.modules.programs.dev.langs.ansible = {enable = mkEnableOption "ansible";};

  config = mkIf cfg.enable {
    home.packages = [
      pkgs.ansible
    ];
  };
}
