{ ... }:

{
  programs.swaylock = {
    enable = true;
    settings = {
      daemonize = true;
      show-failed-attempts = true;
      clock = true;
      indicator = true;
      indicator-radius = 100;
      indicator-thickness = 8;

      # GitHub Dark Dimmed Colors
      color = "22272e";
      font = "JetBrainsMono Nerd Font";
      font-size = 24;

      ring-color = "539bf5";
      key-hl-color = "57ab5a";
      line-color = "373e47";
      inside-color = "1c2128";
      separator-color = "00000000";

      ring-ver-color = "539bf5";
      inside-ver-color = "1c2128";

      ring-wrong-color = "e5534b";
      inside-wrong-color = "1c2128";

      text-color = "adbac7";
      text-ver-color = "539bf5";
      text-wrong-color = "e5534b";
    };
  };
}
