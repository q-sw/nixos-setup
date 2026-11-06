{ ... }:

{
  # Configuration spécifique pour l'exécution dans une VM QEMU de test
  virtualisation.vmVariant = {
    virtualisation = {
      memorySize = 4096; # 4 Go de mémoire pour les tests Sway/Ghostty/Neovim
      cores = 4;
    };

    # Mot de passe par défaut et autologin sur le TTY1 pour la VM
    users.users.qsw.initialPassword = "qsw";
    services.getty.autologinUser = "qsw";

    # Compatibilité curseur souris Wayland pour le GPU virtuel
    environment.variables = {
      WLR_NO_HARDWARE_CURSORS = "1";
    };

    # Démarrage automatique de Sway dès la connexion au TTY1 dans la VM
    environment.loginShellInit = ''
      if [ -z "$WAYLAND_DISPLAY" ] && [ "$XDG_VTNR" -eq 1 ]; then
        exec sway
      fi
    '';
  };
}
