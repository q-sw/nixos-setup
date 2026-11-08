{ ... }:

{
  services.mako = {
    enable = true;
    settings = {
      font = "JetBrainsMono Nerd Font 10";
      width = 350;
      height = 110;
      margin = "10";
      padding = "12";
      border-size = 2;
      border-radius = 8;
      default-timeout = 5000;

      # Couleurs GitHub Dark Dimmed
      background-color = "#22272ee6";
      text-color = "#adbac7";
      border-color = "#539bf5";
      progress-color = "over #373e47";

      "urgency=high" = {
        border-color = "#e5534b";
        default-timeout = 0;
      };
    };
  };
}
