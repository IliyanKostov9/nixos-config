{
  pkgs,
  lib,
  config,
  ...
}:
with lib;
with config.modules.programs.dev.shell;
let
  fzf-search = pkgs.writeShellApplication {
    name = "fzf-search";
    runtimeInputs = with pkgs; [fzf bat tree];
    excludeShellChecks = ["SC2005"];

    text = ''
      selection=$(find . -type f -o -type d | fzf --cycle --border=thinblock --border-label='| Search here |' --preview 'bat --line-range=:500 {} || tree -C {}' --preview-label='Preview');

      if [ -d "$selection" ]; then
        echo "$selection"
      else
         echo "$(dirname "$selection")"
      fi
    '';
  };

  youtube-download = pkgs.writeShellApplication {
    name = "youtube-download";
    runtimeInputs = with pkgs; [yt-dlp];
    text = ''
      link=''${1:-}
      profile="$HOME/.config/chromium/Profile 2"

      if [ -z "$link" ]; then
        echo "You need to add a youtube link!"
        exit 1
      elif [[ ! "$link" =~ ^https://youtu\.be/ ]]; then
        echo "Youtube link needs to start with https://youtu.be/"
        exit 1
      fi

      yt-dlp -x --audio-format mp3 \
        --no-playlist \
        --cookies-from-browser "chromium+gnomekeyring:$profile" \
        -o "$HOME/Downloads/%(title)s.%(ext)s" "$link"
    '';
  };
  # passbolt-get-password = pkgs.writeShellApplication {
  #   name = "passbolt-get-password";
  #   runtimeInputs = with pkgs-unstable; [ go-passbolt-cli ];
  #   excludeShellChecks = [ ];
  #
  #   text = ''
  #     password_uuid=$(passbolt list resource -c "id" -c "name" | fzf --cycle --border=thinblock --border-label='| Get password secret |' | awk '{print $1;}')
  #     password_entry=$(passbolt get resource --id "$password_uuid")
  #     name=$(echo "''$password_entry" | head -n 2 | tail -n 1 | awk '{print $2;}')
  #     username=$(echo "''$password_entry" | head -n 3 | tail -n 1 | awk '{print $2;}')
  #     password=$(echo "''$password_entry" | head -n 5 | tail -n 1 | awk '{print $2;}')
  #
  #     result=$(echo -e "''${username}\n''${password}" | fzf --cycle --border=thinblock --border-label="| ''$name |")
  #
  #     echo "$result"
  #   '';
  # };
in {
  home.packages = lib.optionals (zsh.enable || bash.enable) [
    fzf-search
    youtube-download
    # passbolt-get-password
  ];
}
