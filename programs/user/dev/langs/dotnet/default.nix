{
  pkgs,
  lib,
  config,
  ...
}:
with lib;
let
  cfg = config.modules.programs.dev.langs.dotnet;
in {
  options.modules.programs.dev.langs.dotnet = {enable = mkEnableOption "dotnet";};

  config = mkIf cfg.enable {
    home.packages = [
      pkgs.dotnetCorePackages.sdk_8_0_1xx
    ];
  };
}
