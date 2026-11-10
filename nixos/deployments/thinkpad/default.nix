{ ... }:

{
  imports = [
    ./hardware-configuration.nix
    # ./disko.nix # Conservé dans le dépôt pour une éventuelle réinstallation complète avec LUKS
    ../../modules/system
  ];

  # Pré-requis système pour la synchronisation KeePass (gnome-keyring PAM, outils CLI)
  services.keepass-sync.enable = true;

  # Rattachement de l'environnement Home-Manager pour l'utilisateur qsw
  home-manager.users.qsw = import ../../modules/home;
}
