{ ... }:

{
  security.rtkit.enable = true;

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    wireplumber.enable = true;

    # Désactiver le module x11-bell qui provoque des crashs (SIGSEGV) de PipeWire
    # lors des déconnexions ou rechargements de display XWayland sous Sway
    extraConfig.pipewire = {
      "10-disable-x11-bell" = {
        "context.properties" = {
          "module.x11.bell" = false;
        };
      };
    };

    # Basculement automatique des flux audio (entrée & sortie) lors de la connexion
    # d'un périphérique audio (casque Bluetooth, écouteurs, DAC USB)
    extraConfig.pipewire-pulse = {
      "10-switch-on-connect" = {
        "pulse.cmd" = [
          {
            cmd = "load-module";
            args = "module-switch-on-connect";
          }
        ];
      };
    };

    # Priorité élevée pour les périphériques Bluetooth dans WirePlumber et basculement automatique
    # du profil casque (A2DP haute qualité <-> micro HSP/HFP lors d'appels)
    wireplumber.extraConfig = {
      "10-bluetooth-policy" = {
        "wireplumber.settings" = {
          "bluetooth.autoswitch-to-headset-profile" = true;
        };
        "monitor.bluez.rules" = [
          {
            matches = [
              {
                "node.name" = "~bluez_output.*";
              }
            ];
            actions = {
              update-props = {
                "priority.driver" = 2050;
                "priority.session" = 2050;
              };
            };
          }
          {
            matches = [
              {
                "node.name" = "~bluez_input.*";
              }
            ];
            actions = {
              update-props = {
                "priority.driver" = 2050;
                "priority.session" = 2050;
              };
            };
          }
        ];
      };

      # Empêcher WirePlumber de figer la carte son interne (Realtek ALC257 / UCM)
      # sur le profil "HiFi (Mic1, Mic2, Speaker)", ce qui bloque la bascule automatique
      # vers "HiFi (Headphones, Mic1, Mic2)" lors du branchement d'un casque en jack 3.5mm
      "20-jack-autoswitch" = {
        "wireplumber.settings" = {
          "device.restore-profile" = false;
        };
      };
    };
  };
}
