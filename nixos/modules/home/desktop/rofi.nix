{ pkgs, ... }:

let
  catppuccinTheme = pkgs.writeText "rofi-catppuccin-mocha.rasi" ''
    * {
      bg-col: #1e1e2e;
      bg-col-light: #1e1e2e;
      border-col: #cba6f7;
      selected-col: #313244;
      blue: #89b4fa;
      fg-col: #cdd6f4;
      fg-col2: #f38ba8;
      grey: #6c7086;
      width: 600px;
      font: "JetBrainsMono Nerd Font 12";
    }

    window {
      height: 380px;
      border: 2px;
      border-color: @border-col;
      background-color: @bg-col;
      border-radius: 10px;
    }

    mainbox {
      background-color: @bg-col;
    }

    inputbar {
      children: [prompt, entry];
      background-color: @bg-col;
      border-radius: 5px;
      padding: 2px;
    }

    prompt {
      background-color: @blue;
      padding: 6px;
      text-color: @bg-col;
      border-radius: 4px;
      margin: 20px 0px 0px 20px;
    }

    entry {
      padding: 6px;
      margin: 20px 0px 0px 10px;
      text-color: @fg-col;
      background-color: @bg-col;
      placeholder: "Rechercher...";
      placeholder-color: @grey;
    }

    listview {
      border: 0px;
      padding: 6px 0px 0px;
      margin: 10px 0px 0px 20px;
      columns: 1;
      lines: 6;
      background-color: @bg-col;
    }

    element {
      padding: 6px;
      background-color: @bg-col;
      text-color: @fg-col;
    }

    element selected {
      background-color: @selected-col;
      text-color: @fg-col2;
      border-radius: 4px;
    }
  '';
in
{
  programs.rofi = {
    enable = true;
    package = pkgs.rofi;
    theme = "${catppuccinTheme}";

    settings = {
      terminal = "${pkgs.ghostty}/bin/ghostty";
      modi = "drun,run,window";
      show-icons = true;
      display-drun = " Apps";
      display-run = " Run";
      display-window = " Windows";
      drun-display-format = "{icon} {name}";
    };
  };
}
