{ ... }:

{
  services.mako = {
    enable = true;
    font = "JetBrainsMono Nerd Font 10";
    width = 350;
    height = 110;
    margin = "10";
    padding = "12";
    borderSize = 2;
    borderRadius = 8;
    defaultTimeout = 5000;

    # Couleurs Catppuccin Mocha
    backgroundColor = "#1e1e2ee6";
    textColor = "#cdd6f4";
    borderColor = "#cba6f7";
    progressColor = "over #313244";

    extraConfig = ''
      [urgency=high]
      border-color=#f38ba8
      default-timeout=0
    '';
  };
}
