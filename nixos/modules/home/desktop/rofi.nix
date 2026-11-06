{ pkgs, ... }:

{
  programs.rofi = {
    enable = true;
    package = pkgs.rofi-wayland;
    font = "JetBrainsMono Nerd Font 12";
    terminal = "${pkgs.ghostty}/bin/ghostty";

    extraConfig = {
      modi = "drun,run,window";
      show-icons = true;
      display-drun = " Apps";
      display-run = " Run";
      display-window = " Windows";
      drun-display-format = "{icon} {name}";
    };

    theme = let
      inherit (pkgs.formats.rasi {}) generate;
    in
      # Thème rasi Catppuccin Mocha
      generate "catppuccin-mocha" {
        "*" = {
          bg-col = "#1e1e2e";
          bg-col-light = "#1e1e2e";
          border-col = "#cba6f7";
          selected-col = "#313244";
          blue = "#89b4fa";
          fg-col = "#cdd6f4";
          fg-col2 = "#f38ba8";
          grey = "#6c7086";
          width = 600;
        };

        "window" = {
          height = 360;
          border = 2;
          border-color = "@border-col";
          background-color = "@bg-col";
          border-radius = 10;
        };

        "mainbox" = {
          background-color = "@bg-col";
        };

        "inputbar" = {
          children = [ "prompt" "entry" ];
          background-color = "@bg-col";
          border-radius = 5;
          padding = 2;
        };

        "prompt" = {
          background-color = "@blue";
          padding = 6;
          text-color = "@bg-col";
          border-radius = 3;
          margin = "20px 0px 0px 20px";
        };

        "entry" = {
          padding = 6;
          margin = "20px 0px 0px 10px";
          text-color = "@fg-col";
          background-color = "@bg-col";
          placeholder-color = "@grey";
          placeholder = "Rechercher...";
        };

        "listview" = {
          border = "0px 0px 0px";
          padding = "6px 0px 0px";
          margin = "10px 0px 0px 20px";
          columns = 1;
          lines = 6;
          background-color = "@bg-col";
        };

        "element" = {
          padding = 5;
          background-color = "@bg-col";
          text-color = "@fg-col";
        };

        "element selected" = {
          background-color = "@selected-col";
          text-color = "@fg-col2";
          border-radius = 4;
        };
      };
  };
}
