{ pkgs, ... }:

{
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
    settings = {
      General = {
        Enable = "Source,Sink,Media,Socket";
        Experimental = true; # Permet la remontée du pourcentage de batterie des périphériques
      };
    };
  };

  services.blueman.enable = true;
}
