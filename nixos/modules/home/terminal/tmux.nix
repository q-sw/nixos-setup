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

      # Palette et statut GitHub Dark Dimmed
      set -g status-position bottom
      set -g status-style "bg=#1c2128,fg=#adbac7"
      set -g status-left-length 40
      set -g status-left "#[bg=#539bf5,fg=#1c2128,bold] #S #[bg=#1c2128,fg=#adbac7] "
      set -g status-right-length 80
      set -g status-right "#[fg=#768390]%d/%m %H:%M #[bg=#444c56,fg=#adbac7] #h "
      set -g window-status-format "#[fg=#768390,bg=#1c2128] #I:#W "
      set -g window-status-current-format "#[fg=#ffffff,bg=#373e47,bold] #I:#W "
      set -g pane-border-style "fg=#373e47"
      set -g pane-active-border-style "fg=#539bf5"
      set -g message-style "bg=#539bf5,fg=#1c2128,bold"

      # Persistance automatique via continuum
      set -g @continuum-restore 'on'

      # Popup flottante pour l'agent IA agy (Ctrl-a a)
      bind a display-popup -E -w 85% -h 85% -d "#{pane_current_path}" "agy"
    '';
  };
}
