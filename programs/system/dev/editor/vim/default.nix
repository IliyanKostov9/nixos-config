{
  lib,
  config,
  ...
}:
with lib;
let
  cfg = config.modules.programs.dev.editor.vim;
in {
  options.modules.programs.dev.editor.vim = {enable = mkEnableOption "vim";};

  config = mkIf cfg.enable {
    programs.vim = {
      enable = true;
      defaultEditor = lib.mkDefault false;
    };
  };
}
