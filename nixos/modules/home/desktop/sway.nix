{ pkgs, lib, ... }:

let
  mod = "Mod4";

  # Script de gestion intelligente du capot (Clamshell mode si écran externe branché)
  clamshellScript = pkgs.writeShellScript "sway-clamshell" ''
    if ${pkgs.sway}/bin/swaymsg -t get_outputs | ${pkgs.jq}/bin/jq -e '.[] | select(.name != "eDP-1" and .active == true)' > /dev/null; then
      ${pkgs.sway}/bin/swaymsg output eDP-1 disable
    else
      ${pkgs.swaylock}/bin/swaylock -f
    fi
  '';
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
          { app_id = "^pavucontrol$"; }
          { app_id = "^org\\.pulseaudio\\.pavucontrol$"; }
          { app_id = "^blueman-manager$"; }
        ];
      };

      colors = {
        focused = {
          border = "#539bf5";
          background = "#22272e";
          text = "#adbac7";
          indicator = "#539bf5";
          childBorder = "#539bf5";
        };
        focusedInactive = {
          border = "#444c56";
          background = "#22272e";
          text = "#768390";
          indicator = "#444c56";
          childBorder = "#444c56";
        };
        unfocused = {
          border = "#373e47";
          background = "#1c2128";
          text = "#768390";
          indicator = "#373e47";
          childBorder = "#373e47";
        };
        urgent = {
          border = "#e5534b";
          background = "#e5534b";
          text = "#ffffff";
          indicator = "#e5534b";
          childBorder = "#e5534b";
        };
      };

      keybindings = lib.mkOptionDefault {
        # Lancement applications
        "${mod}+Return" = "exec ghostty";
        "${mod}+d" = "exec rofi -show drun";
        "${mod}+b" = "exec firefox";
        "${mod}+Shift+g" = "exec goland";
        "${mod}+e" = "exec nautilus";
        "${mod}+Shift+y" = "exec ghostty -e yazi";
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

        # Déplacement d'un workspace complet vers un autre écran
        "${mod}+o" = "move workspace to output next";
        "${mod}+Control+h" = "move workspace to output left";
        "${mod}+Control+j" = "move workspace to output down";
        "${mod}+Control+k" = "move workspace to output up";
        "${mod}+Control+l" = "move workspace to output right";
        "${mod}+Control+Left" = "move workspace to output left";
        "${mod}+Control+Down" = "move workspace to output down";
        "${mod}+Control+Up" = "move workspace to output up";
        "${mod}+Control+Right" = "move workspace to output right";

        # Captures d'écran avec slurp et wl-copy
        "${mod}+Shift+s" = "exec grim -g \"$(slurp)\" - | wl-copy";

        # Gestion réseau, Bluetooth et Audio
        "${mod}+Shift+w" = "exec networkmanager_dmenu";
        "${mod}+Shift+b" = "exec blueman-manager";
        "${mod}+Shift+v" = "exec pavucontrol";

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

      # Assignation automatique des fenêtres aux workspaces dédiés
      assigns = {
        "2" = [
          { app_id = "^google-chrome.*$"; }
          { class = "^Google-chrome.*$"; }
        ];
        "4" = [
          { app_id = "^org\\.keepassxc\\.KeePassXC$"; }
          { class = "^KeePassXC$"; }
        ];
      };

      # Démarrage automatique de la session de travail
      startup = [
        # Applets de la barre système (Wi-Fi et Bluetooth)
        { command = "nm-applet --indicator"; }
        { command = "blueman-applet"; }
        # Workspace 1 : Terminal Ghostty
        { command = "swaymsg 'workspace number 1; exec ghostty'"; }
        # Workspace 2 : Google Chrome
        { command = "google-chrome"; }
        # Workspace 4 : KeePassXC
        { command = "keepassxc"; }
        # Focus final sur le workspace 1 (terminal prêt à travailler)
        { command = "swaymsg 'workspace number 1'"; }
      ];
    };

    extraConfig = ''
      # Gestion intelligente du capot (Clamshell si écran externe branché, sinon verrouillage)
      bindswitch --reload --locked lid:on exec ${clamshellScript}
      bindswitch --reload --locked lid:off exec ${pkgs.sway}/bin/swaymsg output eDP-1 enable

      # Assignation résiliente des workspaces avec fallback vers l'écran interne du portable
      # Samsung C27F390 (gauche / principal horizontal)
      workspace 1 output "Samsung Electric Company C27F390 H4ZM502967" DP-8 DP-12 eDP-1
      workspace 2 output "Samsung Electric Company C27F390 H4ZM502967" DP-8 DP-12 eDP-1
      workspace 3 output "Samsung Electric Company C27F390 H4ZM502967" DP-8 DP-12 eDP-1
      # HP E243i (droite / vertical portrait)
      workspace 4 output "HP Inc. HP E243i 6CM9171GF4" DP-10 DP-9 "Samsung Electric Company C27F390 H4ZM502967" eDP-1
      workspace 5 output "HP Inc. HP E243i 6CM9171GF4" DP-10 DP-9 "Samsung Electric Company C27F390 H4ZM502967" eDP-1
      workspace 6 output "HP Inc. HP E243i 6CM9171GF4" DP-10 DP-9 "Samsung Electric Company C27F390 H4ZM502967" eDP-1
      workspace 10 output eDP-1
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
