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
          scroll-step = 5;
          on-click = "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle";
          on-click-right = "pavucontrol";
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

      #clock, #battery, #cpu, #memory, #network, #pulseaudio, #bluetooth, #tray {
        padding: 0 10px;
        margin: 4px 2px;
        background-color: #1c2128;
        border-radius: 6px;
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
