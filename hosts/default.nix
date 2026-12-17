{
  host_attr,
  lib,
  ...
}:
with lib; {
  imports =
    [
      ./common
    ]
    ++ (
      if elem host_attr.gpu ["amd" "intel"]
      then [./common/gpu/${host_attr.gpu}]
      else if host_attr.gpu == "nvidia"
      then [] # NOTE: return nothing because nvidia module is already imported and is mandatory to be imported on every host!
      else throw "> GPU is unknown ${host_attr.gpu}"
    );

  config.modules = {
    hosts.common = {
      users.defaultShell = "zsh";
      boot = {
        kernel = "7_3";
        enableSecureBoot = true;
      };
      power-saver.enable = true;
      firmware.disableTouchpad = true;
      keyboard = {
        console = "dvorak";
        # NOTE: Props to: https://github.com/ivangeorgiew for providing the missing Dvorak for bg
        extraLayouts.bgd = {
          description = "Bulgarian Dvorak";
          languages = ["bul"];
          symbolsFile = ./common/options/keyboard/layouts/dvorak/bgd;
        };
      };
      garbage-collect = {
        enable = true;
        schedule = "weekly";
      };
      locale = {
        timeZone = "Europe/Sofia";
        defaultLocale = "fr_FR.UTF-8";
      };
      networking.nameservers = [];

      gpu.nvidia = {
        openSource = true;
        channel = "";
        version = "620.85.02";
        sha256_64bit = "sha256-fk2KHmkMo9S5vVZQ0ZRQuGTvlw600Kizp038uEOV5TQ=";
        sha256_aarch64 = "sha256-h30YwEDEoCJG7wpY3zQ9xgajWTrbn8NCvEnm/Tb4vfI=";
        openSha256 = "sha256-pMAfJikevW482raBJdRBfqMwP9tJemA2znTVJRumPCo=";
        settingsSha256 = "sha256-FNI2CPrH4Bwde4lHH4jiR8veuZLkz9mzJqnYfRRkMws=";
        persistencedSha256 = "sha256-VpnStvOPKS7teaUY3enObBuDSaS4F1p71ZyXBV8T8as=";
        prime = {
          enableSync = false;
          enableOffload = true;
        };
      };
    };

    programs = {
      window-manager.sway.enable = true;
      vpn = {
        tailscale.enable = true;
        openvpn = {
          enable = true;
          autoStart = true;
        };
      };

      downloader = {
        curl.enable = true;
        home-manager.enable = true;
        wget.enable = true;
        nix.nix-output-monitor.enable = true;
      };

      lib.nix-ld.enable = true;
      gnome-disable-apps.enable = true;

      security = {
        cryptography.enable = true;
        firejail.enable = true;
        login.enable = true;
      };

      files.enable = true;
      monitor.enable = true;

      desktop-settings = {
        audio.pipewire.enable = true;
        file-manager.pcmanfm.enable = true;
        network.enable = true;
        display-manager.catppuccin-sddm.enable = false; # NOTE: Mouse is invisible when switching to another user
        magic-mouse.enable = true;
      };

      scm.git.enable = true;
      office-suite.enable = true;

      dev = {
        editor.vim.enable = true;
        make.enable = true;
        keyd = {
          enable = false;
          mappings = {
            "rightshift" = "down";
            #"rightcontrol" = "overload(right_control_layer, rightcontrol)";
            "rightcontrol" = "right";
            "rightalt" = "up";
          };
        };
      };
    };
  };
}
