{ ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./disko.nix
    ../../modules/system
  ];

  # Rattachement de l'environnement Home-Manager pour l'utilisateur qsw
  home-manager.users.qsw = import ../../modules/home;
}
