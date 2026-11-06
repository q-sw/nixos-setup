{ ... }:

{
  programs.starship = {
    enable = true;
    enableZshIntegration = true;

    settings = {
      format = "$directory$git_branch$git_status$nix_shell$kubernetes$gcloud$golang$python$cmd_duration$line_break$character";

      character = {
        success_symbol = "[➜](bold #a6e3a1)";
        error_symbol = "[✗](bold #f38ba8)";
      };

      directory = {
        style = "bold #89b4fa";
        truncation_length = 4;
        truncate_to_repo = true;
      };

      git_branch = {
        symbol = " ";
        style = "bold #cba6f7";
      };

      git_status = {
        style = "bold #f38ba8";
      };

      nix_shell = {
        symbol = " ";
        format = "via [$symbol$state]($style) ";
        style = "bold #89dceb";
      };

      kubernetes = {
        disabled = false;
        format = "on [󱃾 $context \\($namespace\\)]($style) ";
        style = "bold #326ce5";
      };

      gcloud = {
        disabled = false;
        format = "on [󱇶 $project]($style) ";
        style = "bold #fab387";
      };

      golang = {
        symbol = " ";
        format = "via [$symbol($version )]($style)";
        style = "bold #74c7ec";
      };

      python = {
        symbol = " ";
        format = "via [${symbol}${pyenv_prefix}(${version} )(\\($virtualenv\\) )]($style)";
        style = "bold #f9e2af";
      };

      cmd_duration = {
        format = "took [$duration]($style) ";
        style = "bold #6c7086";
      };
    };
  };
}
