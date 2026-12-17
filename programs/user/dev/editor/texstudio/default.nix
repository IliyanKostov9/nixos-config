{
  pkgs,
  lib,
  config,
  ...
}:
with lib;
let
  cfg = config.modules.programs.dev.editor.texstudio;
in {
  options.modules.programs.dev.editor.texstudio = {enable = mkEnableOption "texstudio";};

  config = mkIf cfg.enable {
    home.packages = [
      pkgs.texstudio
    ];
  };
}
