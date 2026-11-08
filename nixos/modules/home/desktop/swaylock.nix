{ pkgs, ... }:

{
  programs.swaylock = {
    enable = true;
    package = pkgs.swaylock-effects;

    settings = {
      daemonize = true;
      screenshots = true;
      show-failed-attempts = true;
      clock = true;
      timestr = "%H:%M";
      datestr = "%d %B %Y";

      # Effet de flou dépoli (translucidité) et vignette sur le bureau
      fade-in = "0.2";
      effect-blur = "7x5";
      effect-vignette = "0.5:0.5";

      indicator = true;
      indicator-radius = 120;
      indicator-thickness = 10;

      font = "JetBrainsMono Nerd Font";
      font-size = 24;

      # GitHub Dark Dimmed avec transparence
      color = "00000000";
      inside-color = "1c212880";
      inside-clear-color = "1c212880";
      inside-ver-color = "1c212880";
      inside-wrong-color = "1c212880";

      ring-color = "539bf5";
      ring-clear-color = "e5c07b";
      ring-ver-color = "539bf5";
      ring-wrong-color = "e5534b";

      key-hl-color = "57ab5a";
      bs-hl-color = "e5534b";
      line-color = "00000000";
      separator-color = "00000000";

      text-color = "adbac7";
      text-clear-color = "adbac7";
      text-ver-color = "539bf5";
      text-wrong-color = "e5534b";
    };
  };
}
