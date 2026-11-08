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
      fg-muted: #768390;
      urgent: #e5534b;
      width: 600px;
      font: "JetBrainsMono Nerd Font 12";

      background-color: transparent;
      text-color: @fg-col;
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
      children: [inputbar, listview];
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
      placeholder-color: @fg-muted;
    }

    listview {
      border: 0px;
      padding: 6px 0px 0px;
      margin: 10px 20px 20px 20px;
      columns: 1;
      lines: 6;
      background-color: @bg-col;
    }

    element {
      padding: 8px;
      background-color: transparent;
      text-color: @fg-col;
      border-radius: 6px;
      spacing: 10px;
      cursor: pointer;
    }

    element normal.normal {
      background-color: transparent;
      text-color: @fg-col;
    }

    element alternate.normal {
      background-color: transparent;
      text-color: @fg-col;
    }

    element selected.normal, element selected {
      background-color: @selected-col;
      text-color: @blue;
    }

    element selected.urgent {
      background-color: @urgent;
      text-color: #ffffff;
    }

    element normal.urgent, element alternate.urgent {
      background-color: transparent;
      text-color: @urgent;
    }

    element-icon {
      size: 24px;
      background-color: transparent;
      cursor: inherit;
    }

    element-text {
      background-color: transparent;
      text-color: inherit;
      highlight: inherit;
      cursor: inherit;
      vertical-align: 0.5;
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
