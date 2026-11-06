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
      "input"
    ];
  };

  # Configuration du gestionnaire de paquets Nix
  nix.settings = {
    experimental-features = [ "nix-command" "flakes" ];
    auto-optimise-store = true;
    trusted-users = [ "root" "qsw" ];
  };

  # Permettre les logiciels non-libres
  nixpkgs.config.allowUnfree = true;

  # Version d'état NixOS
  system.stateVersion = "24.11";
}
