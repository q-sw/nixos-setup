{ pkgs, lib, ... }:

{
  imports = [
    ./sway.nix
    ./waybar.nix
    ./rofi.nix
    ./mako.nix
    ./swaylock.nix
    ./kanshi.nix
    ./firefox.nix
    ./keepass-sync.nix
    ./udiskie.nix
  ];

  home.packages = with pkgs; [
    google-chrome
    zenity # Boîtes de dialogue système pour Chrome / Electron / scripts
    keepassxc
    nautilus # Gestionnaire de fichiers graphique GNOME
    jetbrains.goland # IDE Go JetBrains en remplacement de VSCode
    vlc

    # Wi-Fi & Réseau
    networkmanagerapplet
    networkmanager_dmenu

    # Bluetooth
    blueman
    bluetui
    bluez

    # Audio
    pavucontrol
    pulsemixer
  ];

  # Configuration du mode sombre GTK pour Nautilus et les applications Libadwaita / GTK3 / GTK4
  gtk = {
    enable = true;
    theme = {
      name = "adw-gtk3-dark";
      package = pkgs.adw-gtk3;
    };
    iconTheme = {
      name = "Papirus-Dark";
      package = pkgs.papirus-icon-theme;
    };
    gtk3.extraConfig = {
      gtk-application-prefer-dark-theme = 1;
    };
    gtk4.theme = null;
    gtk4.extraConfig = {
      gtk-application-prefer-dark-theme = 1;
    };
  };

  # Configuration globale Qt pour KeePassXC et applications Qt
  qt = {
    enable = true;
    platformTheme.name = "adwaita";
    style.name = "adwaita-dark";
  };

  # Déclaration dconf (critique pour que Libadwaita / Nautilus adopte le thème sombre sous Wayland)
  dconf.settings = {
    "org/gnome/desktop/interface" = {
      color-scheme = "prefer-dark";
      gtk-theme = "adw-gtk3-dark";
    };
  };

  # Initialisation automatique de la configuration sombre pour KeePassXC sans bloquer les droits d'écriture
  home.activation.keepassxcDarkTheme = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    KEEPASS_DIR="$HOME/.config/keepassxc"
    KEEPASS_CFG="$KEEPASS_DIR/keepassxc.ini"
    if [ ! -f "$KEEPASS_CFG" ]; then
      mkdir -p "$KEEPASS_DIR"
      cat > "$KEEPASS_CFG" << 'EOF'
[General]
ConfigVersion=2

[GUI]
ApplicationTheme=dark
EOF
    elif ! grep -q "ApplicationTheme" "$KEEPASS_CFG"; then
      if grep -q "\[GUI\]" "$KEEPASS_CFG"; then
        sed -i '/\[GUI\]/a ApplicationTheme=dark' "$KEEPASS_CFG"
      else
        printf "\n[GUI]\nApplicationTheme=dark\n" >> "$KEEPASS_CFG"
      fi
    else
      sed -i 's/ApplicationTheme=.*/ApplicationTheme=dark/' "$KEEPASS_CFG"
    fi
  '';
}
