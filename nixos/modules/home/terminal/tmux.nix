{ pkgs, ... }:

let
  t = pkgs.writeShellScriptBin "t" ''
    #!/usr/bin/env bash
    tmux_running=$(pgrep tmux)
    if [[ -z $TMUX ]] && [[ -z $tmux_running ]]; then
      tmux start-server
    fi
    if ! tmux has-session -t=main 2> /dev/null; then
      tmux new-session -ds main -c "$HOME"
      tmux rename-window -t main:1 home
      tmux new-window -t main -n dotfiles -c "$HOME/dotfiles" 2>/dev/null || true
    fi
    tmux attach -t main:1
  '';

  tcs = pkgs.writeShellScriptBin "tcs" ''
    #!/usr/bin/env bash

    if [[ $# -eq 1 ]]; then
        selected=$1
    else
        list_projects() {
            for base in "$HOME/dev/active" "$HOME/dev/pro" "$HOME/dev/playground" "$HOME/dev/archive"; do
                [[ -d "$base" ]] || continue
                for dir in "$base"/*; do
                    [[ -d "$dir" ]] || continue
                    if [[ -d "$dir/.bare" ]]; then
                        for wt in "$dir"/*; do
                            [[ -d "$wt" ]] && echo "''${wt#"$HOME/dev/"}"
                        done
                    else
                        echo "''${dir#"$HOME/dev/"}"
                    fi
                done
            done
        }
        choice=$(list_projects | fzf)
        [[ -n $choice ]] && selected="$HOME/dev/$choice"
    fi
    if [[ -z $selected ]]; then
        exit 0
    fi
    if [[ -d "$(dirname "$selected")/.bare" ]]; then
        selected_name="$(basename "$(dirname "$selected")")_$(basename "$selected")"
    else
        selected_name=$(basename "$selected")
    fi
    selected_name=$(echo "$selected_name" | tr . _)
    tmux_running=$(pgrep tmux)
    if [[ -z $TMUX ]] && [[ -z $tmux_running ]]; then
        tmux new-session -ds "''${selected_name}" -c "''${selected}"
        tmux rename-window -t "''${selected_name}:1" vim
        tmux send-keys -t "''${selected_name}:vim" "vim" C-m
        tmux new-window -t "''${selected_name}" -n git -c "''${selected}"
        tmux new-window -t "''${selected_name}" -n ia -c "''${selected}"
        tmux send-keys -t "''${selected_name}:ia" "agy -c" C-m
        tmux new-window -t "''${selected_name}" -n shell -c "''${selected}"
        tmux attach -t "''${selected_name}"
        exit 0
    fi
    if ! tmux has-session -t="''${selected_name}" 2> /dev/null; then
        tmux new-session -ds "''${selected_name}" -c "''${selected}"
        tmux rename-window -t "''${selected_name}:1" vim
        tmux new-window -t "''${selected_name}" -n git -c "''${selected}"
        tmux new-window -t "''${selected_name}" -n ia -c "''${selected}"
        tmux send-keys -t "''${selected_name}:ia" "agy -c" C-m
        tmux new-window -t "''${selected_name}" -n shell -c "''${selected}"
    fi
    tmux switch-client -t "''${selected_name}"
  '';
in
{
  home.packages = [ t tcs ];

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
      {
        plugin = resurrect;
        extraConfig = ''
          set -g @resurrect-strategy-nvim 'session'
          set -g @resurrect-capture-pane-contents 'on'
        '';
      }
      {
        plugin = continuum;
        extraConfig = ''
          set -g @continuum-restore 'on'
          set -g @continuum-save-interval '15'
        '';
      }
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
      set -g status-right "#[fg=#768390]%d/%m %H:%M #[bg=#444c56,fg=#adbac7] #h #(${pkgs.tmuxPlugins.continuum}/share/tmux-plugins/continuum/scripts/continuum_save.sh)"
      set -g window-status-format "#[fg=#768390,bg=#1c2128] #I:#W "
      set -g window-status-current-format "#[fg=#ffffff,bg=#373e47,bold] #I:#W "
      set -g pane-border-style "fg=#373e47"
      set -g pane-active-border-style "fg=#539bf5"
      # tmux >= 3.7 : `fill=` est requis pour recouvrir toute la largeur de la barre de statut
      set -g message-style "bg=#539bf5,fg=#1c2128,bold,fill=#539bf5"
      set -g message-command-style "bg=#373e47,fg=#ffffff,bold,fill=#373e47"

      # Popup flottante pour l'agent IA agy (Ctrl-a a)
      bind a display-popup -E -w 85% -h 85% -d "#{pane_current_path}" "agy -c"

      # Tuer proprement la session active sans passer par choose-tree (contournement bug tmux 3.8)
      bind X confirm-before -p "kill-session #S? (y/n)" kill-session
    '';
  };
}
