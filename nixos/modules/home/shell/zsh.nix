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
      # Navigation rapide
      c = "clear";
      e = "exit";
      dev = "cd ~/dev";
      dl = "cd ~/Downloads";
      doc = "cd ~/Documents";

      # Fichiers & Recherche
      l = "ls -alh";
      ll = "ls -lathr";
      ls = "ls --color=auto";
      grep = "grep --color=auto";
      egrep = "egrep --color=auto";
      fgrep = "fgrep --color=auto";
      cat = "bat --paging=never";

      # Git & LazyGit
      g = "git";
      gs = "git status";
      gc = "git commit -m";
      lg = "lazygit";

      # Éditeur & Notes
      v = "nvim";
      vi = "nvim";
      vim = "nvim";
      qn = "quicknote";

      # AI Assistant
      ai = "agy";

      # Réseau & Bluetooth (TUI clavier)
      wifi = "nmtui";
      bt = "bluetui";

      # Kubernetes & Cloud
      k = "kubectl";
      kc = "kubectx";
      kn = "kubens";

      # Terraform
      tf = "terraform";
      tfa = "terraform apply";
      tfaa = "terraform apply --auto-approve";
      tfd = "terraform destroy";
      tfi = "terraform init";
      tfp = "terraform plan";

      # Conteneurs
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
