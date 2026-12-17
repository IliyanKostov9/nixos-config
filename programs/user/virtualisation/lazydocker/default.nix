{
  lib,
  config,
  ...
}:
with lib;
let
  cfg = config.modules.programs.virtualisation.lazydocker;
in {
  options.modules.programs.virtualisation.lazydocker = {enable = mkEnableOption "lazydocker";};

  config = mkIf cfg.enable {
    programs.lazydocker.enable = true;
  };
}
