{
  lib,
  config,
  ...
}:
with lib;
let
  cfg = config.modules.hosts.common.garbage-collect;
  availableDates = ["weekly" "monthly"];
in {
  options.modules.hosts.common.garbage-collect = {
    enable = mkOption {
      type = types.bool;
      default = true;
      description = mkDoc ''
        Enable garbage collect
      '';
    };

    schedule = mkOption {
      type = types.str;
      default = "weekly";
      description = mkDoc ''
        Schedule for auto deleting generations
      '';
    };
  };

  config = mkIf cfg.enable {
    assertions = [
      {
        assertion = builtins.elem cfg.schedule availableDates;
        message = ''
          Schedule is incorrect! Valid values: ${lib.concatStringsSep '', '' availableDates}
        '';
      }
    ];
    nix = {
      # NOTE: Make PC more responsive
      daemonCPUSchedPolicy = "batch";
      daemonIOSchedClass = "idle";
      settings = {
        fallback = true;
        connect-timeout = 5;
        max-jobs = "auto";
        cores = 0;
        http-connections = 50;
        max-substitution-jobs = 32;
        download-buffer-size = 524288000;
        # NOTE: Keep the devenv project deps when garbage collecting
        keep-outputs = true;
        keep-derivations = true;
      };
      gc = {
        automatic = true;
        dates = cfg.schedule;
        options = "--delete-older-than 7d";
      };
    };
  };
}
