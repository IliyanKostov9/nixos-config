{
  pkgs,
  pkgs-unstable,
  lib,
  config,
  ...
}:
with lib;
let
  cfg = config.modules.programs.dev.langs.python;
in {
  options.modules.programs.dev.langs.python = {enable = mkEnableOption "python";};

  config = mkIf cfg.enable {
    home.packages = [
      pkgs.python3
      pkgs.pipx
      pkgs-unstable.uv
    ];
  };
}
