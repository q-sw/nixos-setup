{ pkgs, ... }:

{
  programs.zsh.enable = true;

  users.users.qsw = {
    isNormalUser = true;
    description = "Quentin";
    shell = pkgs.zsh;
    extraGroups = [
      "wheel"
      "networkmanager"
      "video"
      "audio"
      "docker"
      "libvirtd"
      "input"
    ];
  };

  # Configuration du gestionnaire de paquets Nix et maintenance
  nix.settings = {
    experimental-features = [ "nix-command" "flakes" ];
    auto-optimise-store = true;
    trusted-users = [ "root" "qsw" ];
  };

  # Garbage collector quotidien avec rétention de 10 jours
  nix.gc = {
    automatic = true;
    dates = "daily";
    options = "--delete-older-than 10d";
  };

  # Permettre les logiciels non-libres
  nixpkgs.config.allowUnfree = true;

  # Version d'état NixOS
  system.stateVersion = "24.11";
}
