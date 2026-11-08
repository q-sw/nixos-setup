{ pkgs, ... }:

{
  programs.sway = {
    enable = true;
    wrapperFeatures.gtk = true;
    extraPackages = with pkgs; [
      brightnessctl
      grim
      slurp
      wl-clipboard
      mako
      swayidle
      swaylock-effects
    ];
  };

  # Display Manager : GDM configuré avec session Sway par défaut
  services.displayManager = {
    gdm.enable = true;
    defaultSession = "sway";
  };

  # Trousseau de clés GNOME (déverrouillé automatiquement par GDM au login, recommandé par le wiki Sway)
  services.gnome.gnome-keyring.enable = true;

  # Activation du démon dconf (requis pour les préférences et le mode sombre GTK / Libadwaita)
  programs.dconf.enable = true;

  # Activation du portail XDG Wayland pour la transmission des paramètres et du thème
  xdg.portal = {
    enable = true;
    wlr.enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
    config = {
      common = {
        default = [ "gtk" ];
      };
      sway = {
        default = [ "gtk" ];
        "org.freedesktop.impl.portal.ScreenCast" = [ "wlr" ];
        "org.freedesktop.impl.portal.Screenshot" = [ "wlr" ];
      };
    };
  };

  # Gestion de l'énergie et luminosité matérielle sans sudo
  services.udev.packages = [ pkgs.brightnessctl ];
}
