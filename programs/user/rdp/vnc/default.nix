{
  pkgs-unstable,
  lib,
  config,
  ...
}:
with lib;
let
  cfg = config.modules.programs.rdp.vnc;
in {
  options.modules.programs.rdp.vnc = {enable = mkEnableOption "vnc";};

  config = mkIf cfg.enable {
    home.packages = [
      pkgs-unstable.realvnc-vnc-viewer
    ];
  };
}
