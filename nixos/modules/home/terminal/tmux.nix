{ pkgs, ... }:

{
  programs.tmux = {
    enable = true;
    prefix = "C-a";
    baseIndex = 1;
    keyMode = "vi";
    mouse = true;
    escapeTime = 0;
    terminal = "tmux-256color";
    historyLimit = 50000;

    plugins = with pkgs.tmuxPlugins; [
      sensible
      vim-tmux-navigator
      resurrect
      continuum
      catppuccin
    ];

    extraConfig = ''
      # Support des couleurs 24-bit TrueColor
      set -ag terminal-overrides ",xterm-256color:Tc"

      # Scission de panneaux intuitive avec conservation du répertoire courant
      bind | split-window -h -c "#{pane_current_path}"
      bind - split-window -v -c "#{pane_current_path}"
      unbind '"'
      unbind %

      # Rechargement rapide de la configuration tmux
      bind r source-file ~/.config/tmux/tmux.conf \; display-message "Tmux config reloaded!"

      # Redimensionnement des panneaux au clavier (H, J, K, L)
      bind -r H resize-pane -L 5
      bind -r J resize-pane -D 5
      bind -r K resize-pane -U 5
      bind -r L resize-pane -R 5

      # Mode copie Vi avec intégration du presse-papier Wayland
      bind -T copy-mode-vi v send -X begin-selection
      bind -T copy-mode-vi y send -X copy-pipe-and-cancel "wl-copy"

      # Catppuccin flavor
      set -g @catppuccin_flavor 'mocha'
      set -g @catppuccin_window_status_style 'rounded'

      # Persistance automatique via continuum
      set -g @continuum-restore 'on'

      # Popup flottante pour l'agent IA agy (Ctrl-a a)
      bind a display-popup -E -w 85% -h 85% -d "#{pane_current_path}" "agy"
    '';
  };
}
