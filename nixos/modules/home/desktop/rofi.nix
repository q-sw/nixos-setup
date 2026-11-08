{ pkgs, ... }:

let
  githubTheme = pkgs.writeText "rofi-github-dark-dimmed.rasi" ''
    * {
      bg-col: #22272e;
      bg-col-light: #1c2128;
      border-col: #539bf5;
      selected-col: #373e47;
      blue: #539bf5;
      fg-col: #adbac7;
      fg-col2: #e5534b;
      grey: #768390;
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
    theme = "${githubTheme}";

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
