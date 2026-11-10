{ ... }:

{
  # Démon d'automount pour périphériques amovibles (clés USB, cartes SD, disques externes)
  # Gère le montage automatique, les notifications bureau (libnotify/mako) et le tray Waybar
  services.udiskie = {
    enable = true;
    automount = true;
    notify = true;
    tray = "auto";
  };

  # Déclenchement automatique de tray.target au démarrage de la session graphique (Sway / Waybar)
  systemd.user.targets.tray = {
    Install = {
      WantedBy = [ "graphical-session.target" ];
    };
  };
}
