{ pkgs, ... }:

let
  waybarTodo = pkgs.writeShellScriptBin "waybar-todo" ''
    set -euo pipefail

    TODO_FILE="''${TODO_FILE:-$HOME/Documents/todo.md}"

    # Initialisation du fichier Markdown s'il n'existe pas
    if [ ! -f "$TODO_FILE" ]; then
      mkdir -p "$(dirname "$TODO_FILE")"
      cat << 'EOF' > "$TODO_FILE"
# To-Do List

- [ ] Bienvenue dans votre To-Do List !
EOF
    fi

    refresh_waybar() {
      pkill -RTMIN+8 waybar 2>/dev/null || true
    }

    cmd="''${1:-menu}"

    case "$cmd" in
      status)
        count=$(grep -c '^[[:space:]]*- \[ \]' "$TODO_FILE" 2>/dev/null || true)
        [ -z "$count" ] && count=0

        if [ "$count" -gt 0 ]; then
          tooltip=$(grep '^[[:space:]]*- \[ \]' "$TODO_FILE" | sed -E 's/^[[:space:]]*- \[ \] /• /' | head -n 15)
          tooltip="''${tooltip}

[Clic Gauche] Cocher / Menu
[Clic Droit] Ajouter une tâche"
          class="has-todos"
        else
          tooltip="Aucune tâche en attente !

[Clic Droit] Ajouter une tâche"
          class="empty"
        fi

        ${pkgs.jq}/bin/jq -cn \
          --arg text "󰄲 $count" \
          --arg tooltip "$tooltip" \
          --arg class "$class" \
          '{text: $text, tooltip: $tooltip, class: $class}'
        ;;

      add)
        if [ -n "''${2:-}" ]; then
          task="''${*:2}"
        else
          task=$(${pkgs.rofi}/bin/rofi -dmenu -i -p "󰐕 Nouvelle tâche" \
            -theme-str 'window { width: 600px; height: 120px; } listview { lines: 0; }' </dev/null || true)
        fi

        if [ -n "$task" ]; then
          echo "- [ ] $task" >> "$TODO_FILE"
          refresh_waybar
        fi
        ;;

      edit)
        ${pkgs.ghostty}/bin/ghostty -e nvim "$TODO_FILE"
        refresh_waybar
        ;;

      menu|*)
        menu_items() {
          echo "󰐕  + Ajouter une nouvelle tâche..."
          echo "  Ouvrir todo.md dans Neovim"
          grep '^[[:space:]]*- \[ \]' "$TODO_FILE" 2>/dev/null | sed -E 's/^[[:space:]]*- \[ \] /󰄱  /' || true
          grep '^[[:space:]]*- \[x\]' "$TODO_FILE" 2>/dev/null | sed -E 's/^[[:space:]]*- \[x\] /󰄲  [Terminé] /' || true
        }

        selected=$(menu_items | ${pkgs.rofi}/bin/rofi -dmenu -i -p "󰄲 To-Do" \
          -theme-str 'window { width: 700px; height: 450px; } listview { lines: 10; }' || true)

        if [ -z "$selected" ]; then
          exit 0
        fi

        if [[ "$selected" == "󰐕  + Ajouter une nouvelle tâche..." ]]; then
          exec "$0" add
        elif [[ "$selected" == "  Ouvrir todo.md dans Neovim" ]]; then
          exec "$0" edit
        elif [[ "$selected" == "󰄱  "* ]]; then
          prefix="󰄱  "
          task="''${selected#"$prefix"}"
          escaped_task=$(printf '%s' "$task" | sed 's/[][\\/.*^$]/\\&/g')
          sed -i "0,/^[[:space:]]*- \[ \] $escaped_task$/s/^- \[ \] /- [x] /" "$TODO_FILE"
          refresh_waybar
        elif [[ "$selected" == "󰄲  [Terminé] "* ]]; then
          prefix="󰄲  [Terminé] "
          task="''${selected#"$prefix"}"
          escaped_task=$(printf '%s' "$task" | sed 's/[][\\/.*^$]/\\&/g')
          sed -i "0,/^[[:space:]]*- \[x\] $escaped_task$/s/^- \[x\] /- [ ] /" "$TODO_FILE"
          refresh_waybar
        fi
        ;;
    esac
  '';

  todoCli = pkgs.writeShellScriptBin "todo" ''
    exec ${waybarTodo}/bin/waybar-todo "$@"
  '';
in
{
  home.packages = [ waybarTodo todoCli ];

  programs.waybar = {
    enable = true;
    systemd.enable = true;

    settings = {
      mainBar = {
        layer = "top";
        position = "top";
        height = 34;
        spacing = 6;

        modules-left = [ "sway/workspaces" "sway/mode" "sway/window" ];
        modules-center = [ "clock" ];
        modules-right = [ "custom/todo" "pulseaudio" "cpu" "memory" "battery" "tray" ];

        "sway/workspaces" = {
          disable-scroll = true;
          all-outputs = true;
          format = "{name}";
        };

        "sway/window" = {
          max-length = 40;
          separate-outputs = true;
        };

        "clock" = {
          format = "{:%a %d %b %H:%M}";
          tooltip-format = "<big>{:%Y %B}</big>\n<tt><small>{calendar}</small></tt>";
        };

        "cpu" = {
          format = " {usage}%";
          tooltip = false;
        };

        "memory" = {
          format = " {}%";
        };

        "battery" = {
          states = {
            warning = 30;
            critical = 15;
          };
          format = "{icon} {capacity}%";
          format-charging = "󰂄 {capacity}%";
          format-plugged = " {capacity}%";
          format-icons = [ "󰁺" "󰁻" "󰁼" "󰁽" "󰁾" "󰁿" "󰂀" "󰂁" "󰂂" "󰁹" ];
        };

        "bluetooth" = {
          format = "󰂯 {status}";
          format-connected = "󰂱 {device_alias}";
          format-connected-battery = "󰂱 {device_alias} {device_battery_percentage}%";
          tooltip-format = "{controller_alias}\t{controller_address}\n\n{num_connections} connecté(s)";
          tooltip-format-connected = "{controller_alias}\t{controller_address}\n\n{num_connections} connecté(s)\n\n{device_enumerate}";
          tooltip-format-enumerate-connected = "{device_alias}\t{device_address}";
          on-click = "blueman-manager";
        };

        "network" = {
          format-wifi = " {essid}";
          format-ethernet = "󰈀 {ipaddr}/{cidr}";
          format-disconnected = "󰖪 Déconnecté";
          tooltip-format = "{ifname} via {gwaddr}";
          on-click = "networkmanager_dmenu";
        };

        "pulseaudio" = {
          format = "{icon} {volume}%";
          format-muted = "󰝟 Muted";
          format-icons = {
            default = [ "󰕿" "󰖀" "󰕾" ];
          };
          scroll-step = 5;
          on-click = "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle";
          on-click-right = "pavucontrol";
        };

        "custom/todo" = {
          format = "{}";
          return-type = "json";
          exec = "${waybarTodo}/bin/waybar-todo status";
          on-click = "${waybarTodo}/bin/waybar-todo menu";
          on-click-right = "${waybarTodo}/bin/waybar-todo add";
          interval = 60;
          signal = 8;
        };

        "tray" = {
          spacing = 10;
        };
      };
    };

    style = ''
      * {
        border: none;
        border-radius: 0;
        font-family: "JetBrainsMono Nerd Font", monospace;
        font-size: 13px;
        min-height: 0;
      }

      window#waybar {
        background-color: #22272e;
        color: #adbac7;
        border-bottom: 2px solid #373e47;
      }

      #workspaces button {
        padding: 0 8px;
        background-color: transparent;
        color: #768390;
      }

      #workspaces button.focused {
        background-color: #373e47;
        color: #539bf5;
        border-bottom: 2px solid #539bf5;
      }

      #workspaces button.urgent {
        background-color: #e5534b;
        color: #ffffff;
      }

      #clock, #battery, #cpu, #memory, #network, #pulseaudio, #bluetooth, #custom-todo, #tray {
        padding: 0 10px;
        margin: 4px 2px;
        background-color: #1c2128;
        border-radius: 6px;
      }

      #custom-todo {
        color: #57ab5a;
      }

      #custom-todo.has-todos {
        color: #539bf5;
      }

      #custom-todo.empty {
        color: #768390;
      }

      #bluetooth {
        color: #539bf5;
      }

      #clock {
        color: #539bf5;
        font-weight: bold;
      }

      #battery {
        color: #57ab5a;
      }

      #battery.warning {
        color: #c69026;
      }

      #battery.critical {
        color: #e5534b;
      }

      #network {
        color: #39c5cf;
      }

      #pulseaudio {
        color: #b083f0;
      }

      #cpu {
        color: #f0883e;
      }

      #memory {
        color: #539bf5;
      }
    '';
  };
}
