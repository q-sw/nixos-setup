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

      # Catppuccin Mocha Colors
      color = "1e1e2e";
      font = "JetBrainsMono Nerd Font";
      font-size = 24;

      ring-color = "cba6f7";
      key-hl-color = "a6e3a1";
      line-color = "313244";
      inside-color = "1e1e2e";
      separator-color = "00000000";

      ring-ver-color = "89b4fa";
      inside-ver-color = "1e1e2e";

      ring-wrong-color = "f38ba8";
      inside-wrong-color = "1e1e2e";

      text-color = "cdd6f4";
      text-ver-color = "89b4fa";
      text-wrong-color = "f38ba8";
    };
  };
}
