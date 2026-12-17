{
  pkgs,
  lib,
  config,
  ...
}:
with lib;
let
  cfg = config.modules.programs.dev.editor.vscodium;
in {
  options.modules.programs.dev.editor.vscodium = {enable = mkEnableOption "vscodium";};

  config = mkIf cfg.enable {
    home.packages = [
      pkgs.vscodium
    ];
  };
}
