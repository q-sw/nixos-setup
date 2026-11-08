{ ... }:

{
  imports = [
    ./hardware-configuration.nix
    # ./disko.nix # Conservé dans le dépôt pour une éventuelle réinstallation complète avec LUKS
    ../../modules/system
  ];

  # Rattachement de l'environnement Home-Manager pour l'utilisateur qsw
  home-manager.users.qsw = import ../../modules/home;
}
