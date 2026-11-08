{ pkgs, ... }:

{
  imports = [
    ./sway.nix
    ./waybar.nix
    ./rofi.nix
    ./mako.nix
    ./swaylock.nix
    ./kanshi.nix
  ];

  home.packages = with pkgs; [
    google-chrome
    keepassxc
    nautilus # Gestionnaire de fichiers graphique GNOME

    # Wi-Fi & Réseau
    networkmanagerapplet
    networkmanager_dmenu

    # Bluetooth
    blueman
    bluetui
    bluez
  ];
}
