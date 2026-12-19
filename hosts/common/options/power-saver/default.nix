{
  lib,
  config,
  ...
}:
with lib;
let
  cfg = config.modules.hosts.common.power-saver;
in {
  options.modules.hosts.common.power-saver = {enable = mkEnableOption "power-saver ";};

  config = mkIf cfg.enable {
    networking.networkmanager.wifi.powersave = true; # NOTE: Auto turn the bluetooth on or off
    services = {
      fstrim.enable = true;
      power-profiles-daemon.enable = false;
      tlp = {
        enable = true;
        settings = {
          PLATFORM_PROFILE_ON_BAT = "low-power";
          PLATFORM_PROFILE_ON_AC = "balanced";

          CPU_ENERGY_PERF_POLICY_ON_AC = mkForce "balance_performance";
          CPU_ENERGY_PERF_POLICY_ON_BAT = "power";

          CPU_BOOST_ON_AC = 1;
          CPU_BOOST_ON_BAT = 0;
          CPU_MAX_PERF_ON_AC = mkForce 100;

          CPU_SCALING_GOVERNOR_ON_BAT = "powersave";

          RUNTIME_PM_ON_BAT = "auto";
          PCIE_ASPM_ON_BAT = "powersupersave";
          USB_AUTOSUSPEND = 1;
          SOUND_POWER_SAVE_ON_BAT = 10;
          STOP_CHARGE_THRESH_BAT1 = 1;
        };
      };
    };
  };
}
