{
  pkgs,
  lib,
  config,
  ...
}:
with lib;
let
  cfg = config.modules.programs.dev.container.docker;
in {
  options.modules.programs.dev.container.docker = {enable = mkEnableOption "docker";};

  config = mkIf cfg.enable {
    home.packages = builtins.attrValues {
      inherit
        (pkgs)
        docker
        docker-buildx
        docker-credential-helpers
        ;
      # nerdctl
    };
  };
}
