{
  pkgs,
  lib,
  config,
  ...
}:
with lib;
let
  cfg = config.modules.programs.entertainment.gaming;
in {
  options.modules.programs.entertainment.gaming = {enable = mkEnableOption "gaming";};

  config = mkIf cfg.enable {
    home.packages = with pkgs; [
      steam
      heroic-unwrapped
    ];
  };
}
