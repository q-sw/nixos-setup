{ ... }:

{
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    history = {
      size = 100000;
      save = 100000;
      share = true;
      ignoreDups = true;
      ignoreSpace = true;
    };

    shellAliases = {
      # Navigation & Fichiers
      ls = "eza --icons";
      ll = "eza -l --icons";
      la = "eza -la --icons";
      cat = "bat --paging=never";
      grep = "rg";

      # Éditeur
      v = "nvim";
      vi = "nvim";
      vim = "nvim";

      # AI Assistant
      ai = "agy";

      # Réseau & Bluetooth (TUI clavier)
      wifi = "nmtui";
      bt = "bluetui";

      # Outils SRE / DevOps
      k = "kubectl";
      tf = "terraform";
      g = "git";
      d = "docker";
      dc = "docker compose";

      # NixOS
      nix-switch = "sudo nixos-rebuild switch --flake .#thinkpad";
      nix-test = "sudo nixos-rebuild test --flake .#thinkpad";
      nix-check = "nix flake check --no-build";
    };

    initContent = ''
      # Complétion insensible à la casse
      zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'
      # Navigation dans les menus au clavier
      zstyle ':completion:*' menu select
    '';
  };
}
