{ ... }:

{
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
        modules-right = [ "pulseaudio" "bluetooth" "network" "cpu" "memory" "battery" "tray" ];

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
          on-click = "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle";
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
        background-color: #1e1e2e;
        color: #cdd6f4;
        border-bottom: 2px solid #313244;
      }

      #workspaces button {
        padding: 0 8px;
        background-color: transparent;
        color: #a6adc8;
      }

      #workspaces button.focused {
        background-color: #313244;
        color: #cba6f7;
        border-bottom: 2px solid #cba6f7;
      }

      #workspaces button.urgent {
        background-color: #f38ba8;
        color: #11111b;
      }

      #clock, #battery, #cpu, #memory, #network, #pulseaudio, #bluetooth, #tray {
        padding: 0 10px;
        margin: 4px 2px;
        background-color: #181825;
        border-radius: 6px;
      }

      #bluetooth {
        color: #89b4fa;
      }

      #clock {
        color: #89b4fa;
        font-weight: bold;
      }

      #battery {
        color: #a6e3a1;
      }

      #battery.warning {
        color: #f9e2af;
      }

      #battery.critical {
        color: #f38ba8;
      }

      #network {
        color: #94e2d5;
      }

      #pulseaudio {
        color: #f5c2e7;
      }

      #cpu {
        color: #fab387;
      }

      #memory {
        color: #cba6f7;
      }
    '';
  };
}
