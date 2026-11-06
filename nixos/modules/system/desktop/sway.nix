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
      swaylock
    ];
  };

  # Activation du portail XDG Wayland
  xdg.portal = {
    enable = true;
    wlr.enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
  };

  # Gestion de l'énergie et luminosité matérielle sans sudo
  services.udev.packages = [ pkgs.brightnessctl ];
}
