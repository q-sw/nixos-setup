{ pkgs, lib, ... }:

let
  mod = "Mod4";
in
{
  wayland.windowManager.sway = {
    enable = true;
    config = {
      modifier = mod;
      terminal = "ghostty";
      menu = "rofi -show drun";

      input = {
        "type:keyboard" = {
          xkb_layout = "us";
          xkb_numlock = "enabled";
        };
        "type:touchpad" = {
          tap = "enabled";
          natural_scroll = "enabled";
          dwt = "enabled";
        };
      };

      fonts = {
        names = [ "JetBrainsMono Nerd Font" ];
        size = 10.0;
      };

      gaps = {
        inner = 5;
        outer = 3;
        smartGaps = true;
      };

      window = {
        border = 2;
        titlebar = false;
      };

      floating = {
        criteria = [
          { title = "^Antigravity AI$"; }
        ];
      };

      colors = {
        focused = {
          border = "#cba6f7";
          background = "#1e1e2e";
          text = "#cdd6f4";
          indicator = "#b4befe";
          childBorder = "#cba6f7";
        };
        focusedInactive = {
          border = "#45475a";
          background = "#1e1e2e";
          text = "#a6adc8";
          indicator = "#45475a";
          childBorder = "#45475a";
        };
        unfocused = {
          border = "#313244";
          background = "#1e1e2e";
          text = "#6c7086";
          indicator = "#313244";
          childBorder = "#313244";
        };
        urgent = {
          border = "#f38ba8";
          background = "#eba0ac";
          text = "#11111b";
          indicator = "#f38ba8";
          childBorder = "#f38ba8";
        };
      };

      keybindings = lib.mkOptionDefault {
        # Lancement applications
        "${mod}+Return" = "exec ghostty";
        "${mod}+d" = "exec rofi -show drun";
        "${mod}+a" = "exec ghostty --title='Antigravity AI' -e agy";
        "${mod}+Shift+q" = "kill";

        # Navigation Vim-like
        "${mod}+h" = "focus left";
        "${mod}+j" = "focus down";
        "${mod}+k" = "focus up";
        "${mod}+l" = "focus right";

        # Déplacement fenêtres Vim-like
        "${mod}+Shift+h" = "move left";
        "${mod}+Shift+j" = "move down";
        "${mod}+Shift+k" = "move up";
        "${mod}+Shift+l" = "move right";

        # Captures d'écran avec slurp et wl-copy
        "${mod}+Shift+s" = "exec grim -g \"$(slurp)\" - | wl-copy";

        # Verrouillage écran manuel
        "${mod}+Escape" = "exec swaylock -f";

        # Contrôles matériels Audio (Pipewire via wpctl)
        "XF86AudioRaiseVolume" = "exec wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+";
        "XF86AudioLowerVolume" = "exec wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-";
        "XF86AudioMute" = "exec wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle";
        "XF86AudioMicMute" = "exec wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle";

        # Contrôles luminosité (brightnessctl)
        "XF86MonBrightnessUp" = "exec brightnessctl set +5%";
        "XF86MonBrightnessDown" = "exec brightnessctl set 5%-";
      };

      bars = [ ]; # Waybar gère la barre de statut
    };

    extraConfig = ''
      # Verrouillage automatique à la fermeture du capot
      bindswitch --reload --locked lid:on exec swaylock -f
    '';
  };

  # Démon swayidle
  services.swayidle = {
    enable = true;
    events = {
      before-sleep = "${pkgs.swaylock}/bin/swaylock -f";
      lock = "${pkgs.swaylock}/bin/swaylock -f";
    };
    timeouts = [
      { timeout = 300; command = "${pkgs.sway}/bin/swaymsg 'output * power off'"; resumeCommand = "${pkgs.sway}/bin/swaymsg 'output * power on'"; }
      { timeout = 600; command = "${pkgs.swaylock}/bin/swaylock -f"; }
    ];
  };
}
