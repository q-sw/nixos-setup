{ config, ... }:

{
  imports = [
    ./zsh.nix
    ./starship.nix
    ./direnv.nix
    ./tools.nix
  ];

  # Gestion automatique des dossiers utilisateurs standards avec ajout de ~/dev
  xdg.userDirs = {
    enable = true;
    createDirectories = true;
    setSessionVariables = true;
    extraConfig = {
      DEV = "${config.home.homeDirectory}/dev";
    };
  };
}
