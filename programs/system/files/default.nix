{
  pkgs,
  lib,
  config,
  ...
}:
with lib;
let
  cfg = config.modules.programs.files;
in {
  options.modules.programs.files = {enable = mkEnableOption "files";};

  config = mkIf cfg.enable {
    environment.systemPackages = with pkgs; [
      tree
      zip
      unzip
      p7zip
    ];
  };
}
