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

      # Couleurs Catppuccin Mocha
      background-color = "#1e1e2ee6";
      text-color = "#cdd6f4";
      border-color = "#cba6f7";
      progress-color = "over #313244";

      "urgency=high" = {
        border-color = "#f38ba8";
        default-timeout = 0;
      };
    };
  };
}
