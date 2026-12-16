{
  host_attr,
  pkgs,
  ...
}: let
in {
  # NOTE: Turns off the text login prompt (used for GUI login only)
  systemd.services = {
    "getty@tty1".enable = false;
    "autovt@tty1".enable = false;
  };
  services = {
    displayManager = {
      gdm.enable = false;
      autoLogin = {
        enable = builtins.hasAttr "autoLoginUser" host_attr;
        user = host_attr.autoLoginUser;
      };
      sddm = {
        enable = true;
        wayland.enable = true;
        package = pkgs.kdePackages.sddm;
      };
    };
    xserver = {
      enable = true;
      # Disable screen turning off after 10 mins
      deviceSection = ''
        Option "BlankTime" "0"
        Option "StandbyTime" "0"
        Option "SuspendTime" "0"
        Option "OffTime" "0"
        Option "DPMS" "false"
      '';
    };
    logind.settings.Login = {
      HandlePowerKey = "suspend";
      HandleLidSwitch = "suspend";
      HandleLidSwitchExternalPower = "suspend";
      HandleLidSwitchDocked = "ignore"; # NOTE: Do not put the laptop in sleep when the lid is closed only if it's connected to an external monitor
    };
  };
}
