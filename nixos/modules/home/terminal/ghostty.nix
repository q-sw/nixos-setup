{ pkgs, ... }:

{
  home.packages = [ pkgs.ghostty ];

  xdg.configFile."ghostty/config".text = ''
    theme = GitHub Dark Dimmed
    font-family = "JetBrainsMono Nerd Font"
    font-size = 12
    window-padding-x = 12
    window-padding-y = 12
    window-decoration = false
    confirm-close-surface = false
    gtk-titlebar = false
    cursor-style = block
    cursor-style-blink = false
    shell-integration = zsh
    mouse-hide-while-typing = true
  '';
}
