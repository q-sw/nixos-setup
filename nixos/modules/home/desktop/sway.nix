{ pkgs, lib, ... }:

let
  mod = "Mod4";

  # Script de gestion intelligente du capot (Clamshell mode si écran externe branché)
  clamshellScript = pkgs.writeShellScript "sway-clamshell" ''
    if ${pkgs.sway}/bin/swaymsg -t get_outputs | ${pkgs.jq}/bin/jq -e '.[] | select(.name != "eDP-1" and .active == true)' > /dev/null; then
      ${pkgs.sway}/bin/swaymsg output eDP-1 disable
    else
      ${pkgs.swaylock-effects}/bin/swaylock -f
    fi
  '';

  # Cheat Sheet interactif des raccourcis Sway, Tmux et Neovim via Rofi
  cheatsheetScript = pkgs.writeShellScriptBin "sway-cheatsheet" ''
    cat << 'EOF' | ${pkgs.rofi}/bin/rofi -dmenu -i -p "⌨ Raccourcis" -mesg "Filtrez par mot-clé, touche ou outil (Sway, Tmux, Neovim)" -markup-rows -theme-str 'window { width: 960px; height: 580px; } listview { lines: 14; }' > /dev/null
<span color='#539bf5' weight='bold'>[Sway]  </span> <span color='#e5c07b' weight='bold'>Super + Return          </span> <span color='#adbac7'>Ouvrir le terminal Ghostty</span>
<span color='#539bf5' weight='bold'>[Sway]  </span> <span color='#e5c07b' weight='bold'>Super + n               </span> <span color='#adbac7'>Quick Note Markdown du jour (Neovim)</span>
<span color='#539bf5' weight='bold'>[Sway]  </span> <span color='#e5c07b' weight='bold'>Super + t               </span> <span color='#adbac7'>Ajouter rapidement une tâche To-Do (Rofi)</span>
<span color='#539bf5' weight='bold'>[Sway]  </span> <span color='#e5c07b' weight='bold'>Super + Shift + t       </span> <span color='#adbac7'>Menu To-Do list interactif (Waybar / Rofi)</span>
<span color='#539bf5' weight='bold'>[Sway]  </span> <span color='#e5c07b' weight='bold'>Super + d               </span> <span color='#adbac7'>Lanceur d'applications (Rofi)</span>
<span color='#539bf5' weight='bold'>[Sway]  </span> <span color='#e5c07b' weight='bold'>Super + /               </span> <span color='#adbac7'>Afficher ce menu des raccourcis (Cheat Sheet)</span>
<span color='#539bf5' weight='bold'>[Sway]  </span> <span color='#e5c07b' weight='bold'>Super + b               </span> <span color='#adbac7'>Lancer Firefox</span>
<span color='#539bf5' weight='bold'>[Sway]  </span> <span color='#e5c07b' weight='bold'>Super + e               </span> <span color='#adbac7'>Explorateur de fichiers (Nautilus)</span>
<span color='#539bf5' weight='bold'>[Sway]  </span> <span color='#e5c07b' weight='bold'>Super + Shift + g       </span> <span color='#adbac7'>Lancer l'IDE JetBrains GoLand</span>
<span color='#539bf5' weight='bold'>[Sway]  </span> <span color='#e5c07b' weight='bold'>Super + Shift + y       </span> <span color='#adbac7'>Explorateur terminal Yazi</span>
<span color='#539bf5' weight='bold'>[Sway]  </span> <span color='#e5c07b' weight='bold'>Super + a               </span> <span color='#adbac7'>Antigravity AI (agy CLI)</span>
<span color='#539bf5' weight='bold'>[Sway]  </span> <span color='#e5c07b' weight='bold'>Super + Shift + q       </span> <span color='#adbac7'>Fermer la fenêtre active (Kill)</span>
<span color='#539bf5' weight='bold'>[Sway]  </span> <span color='#e5c07b' weight='bold'>Super + f               </span> <span color='#adbac7'>Plein écran (Fullscreen toggle)</span>
<span color='#539bf5' weight='bold'>[Sway]  </span> <span color='#e5c07b' weight='bold'>Super + w               </span> <span color='#adbac7'>Basculer le mode onglets (Tabbed / Tiling)</span>
<span color='#539bf5' weight='bold'>[Sway]  </span> <span color='#e5c07b' weight='bold'>Super + Tab / Shift+Tab </span> <span color='#adbac7'>Changer d'onglet (Onglet suivant / précédent)</span>
<span color='#539bf5' weight='bold'>[Sway]  </span> <span color='#e5c07b' weight='bold'>Super + Shift + Space   </span> <span color='#adbac7'>Basculer fenêtre flottante</span>
<span color='#539bf5' weight='bold'>[Sway]  </span> <span color='#e5c07b' weight='bold'>Super + h / j / k / l   </span> <span color='#adbac7'>Navigation fenêtres (Gauche, Bas, Haut, Droite)</span>
<span color='#539bf5' weight='bold'>[Sway]  </span> <span color='#e5c07b' weight='bold'>Super + Shift + h/j/k/l </span> <span color='#adbac7'>Déplacer la fenêtre (Gauche, Bas, Haut, Droite)</span>
<span color='#539bf5' weight='bold'>[Sway]  </span> <span color='#e5c07b' weight='bold'>Super + 1 .. 6          </span> <span color='#adbac7'>Aller au Workspace (1-3: Samsung horizontal, 4-6: HP portrait)</span>
<span color='#539bf5' weight='bold'>[Sway]  </span> <span color='#e5c07b' weight='bold'>Super + Shift + 1 .. 6  </span> <span color='#adbac7'>Envoyer la fenêtre vers Workspace 1 .. 6</span>
<span color='#539bf5' weight='bold'>[Sway]  </span> <span color='#e5c07b' weight='bold'>Super + o               </span> <span color='#adbac7'>Déplacer le workspace vers l'écran suivant</span>
<span color='#539bf5' weight='bold'>[Sway]  </span> <span color='#e5c07b' weight='bold'>Super + Ctrl + h / l    </span> <span color='#adbac7'>Déplacer le workspace vers l'écran gauche / droite</span>
<span color='#539bf5' weight='bold'>[Sway]  </span> <span color='#e5c07b' weight='bold'>Super + Ctrl + j / k    </span> <span color='#adbac7'>Déplacer le workspace vers l'écran bas / haut</span>
<span color='#539bf5' weight='bold'>[Sway]  </span> <span color='#e5c07b' weight='bold'>Super + Shift + s       </span> <span color='#adbac7'>Capture d'écran (zone interactive vers presse-papier)</span>
<span color='#539bf5' weight='bold'>[Sway]  </span> <span color='#e5c07b' weight='bold'>Super + Shift + v       </span> <span color='#adbac7'>Gestionnaire de volume audio (Pavucontrol)</span>
<span color='#539bf5' weight='bold'>[Sway]  </span> <span color='#e5c07b' weight='bold'>Super + Shift + w       </span> <span color='#adbac7'>Sélecteur Wi-Fi / Réseau (NetworkManager)</span>
<span color='#539bf5' weight='bold'>[Sway]  </span> <span color='#e5c07b' weight='bold'>Super + Shift + b       </span> <span color='#adbac7'>Gestionnaire Bluetooth (Blueman)</span>
<span color='#539bf5' weight='bold'>[Sway]  </span> <span color='#e5c07b' weight='bold'>Super + Shift + c       </span> <span color='#adbac7'>Recharger la configuration Sway</span>
<span color='#539bf5' weight='bold'>[Sway]  </span> <span color='#e5c07b' weight='bold'>Super + Escape          </span> <span color='#adbac7'>Verrouiller la session (Swaylock)</span>
<span color='#539bf5' weight='bold'>[Sway]  </span> <span color='#e5c07b' weight='bold'>Super + Shift + e       </span> <span color='#adbac7'>Quitter Sway (Déconnexion Wayland)</span>
<span color='#7ee787' weight='bold'>[Tmux]  </span> <span color='#e5c07b' weight='bold'>Ctrl + a                </span> <span color='#adbac7'>Touche Préfixe principale de Tmux</span>
<span color='#7ee787' weight='bold'>[Tmux]  </span> <span color='#e5c07b' weight='bold'>Ctrl + a  |             </span> <span color='#adbac7'>Scinder le panneau verticalement (droite)</span>
<span color='#7ee787' weight='bold'>[Tmux]  </span> <span color='#e5c07b' weight='bold'>Ctrl + a  -             </span> <span color='#adbac7'>Scinder le panneau horizontalement (bas)</span>
<span color='#7ee787' weight='bold'>[Tmux]  </span> <span color='#e5c07b' weight='bold'>Ctrl + a  c             </span> <span color='#adbac7'>Créer une nouvelle fenêtre</span>
<span color='#7ee787' weight='bold'>[Tmux]  </span> <span color='#e5c07b' weight='bold'>Ctrl + a  1 .. 9        </span> <span color='#adbac7'>Basculer vers la fenêtre 1 .. 9</span>
<span color='#7ee787' weight='bold'>[Tmux]  </span> <span color='#e5c07b' weight='bold'>Ctrl + a  z             </span> <span color='#adbac7'>Zoomer / Dézoomer le panneau actif (Plein écran)</span>
<span color='#7ee787' weight='bold'>[Tmux]  </span> <span color='#e5c07b' weight='bold'>Ctrl + a  s             </span> <span color='#adbac7'>Sélecteur de projet interactif (Finder fzf)</span>
<span color='#7ee787' weight='bold'>[Tmux]  </span> <span color='#e5c07b' weight='bold'>Ctrl + a  x             </span> <span color='#adbac7'>Fermer le panneau actif</span>
<span color='#7ee787' weight='bold'>[Tmux]  </span> <span color='#e5c07b' weight='bold'>Ctrl + a  H / J / K / L </span> <span color='#adbac7'>Redimensionner les panneaux (Gauche/Bas/Haut/Droite)</span>
<span color='#7ee787' weight='bold'>[Tmux]  </span> <span color='#e5c07b' weight='bold'>Ctrl + a  [             </span> <span color='#adbac7'>Mode Copie / Défilement historique (Vi)</span>
<span color='#7ee787' weight='bold'>[Tmux]  </span> <span color='#e5c07b' weight='bold'>Ctrl + a  r             </span> <span color='#adbac7'>Recharger la configuration Tmux</span>
<span color='#7ee787' weight='bold'>[Tmux]  </span> <span color='#e5c07b' weight='bold'>Ctrl + a  ?             </span> <span color='#adbac7'>Aide interactive native des touches Tmux</span>
<span color='#f0883e' weight='bold'>[Neovim]</span> <span color='#e5c07b' weight='bold'>Space                   </span> <span color='#adbac7'>Touche Leader principale de Neovim</span>
<span color='#f0883e' weight='bold'>[Neovim]</span> <span color='#e5c07b' weight='bold'>jk  ou  jj              </span> <span color='#adbac7'>Sortir rapidement du mode insertion</span>
<span color='#f0883e' weight='bold'>[Neovim]</span> <span color='#e5c07b' weight='bold'>Space + f + f           </span> <span color='#adbac7'>Rechercher des fichiers dans le projet (Telescope)</span>
<span color='#f0883e' weight='bold'>[Neovim]</span> <span color='#e5c07b' weight='bold'>Space + f + g           </span> <span color='#adbac7'>Rechercher du texte dans les fichiers (Live Grep)</span>
<span color='#f0883e' weight='bold'>[Neovim]</span> <span color='#e5c07b' weight='bold'>Space + f + b           </span> <span color='#adbac7'>Parcourir les buffers ouverts (Telescope)</span>
<span color='#f0883e' weight='bold'>[Neovim]</span> <span color='#e5c07b' weight='bold'>Space + f + d           </span> <span color='#adbac7'>Afficher les diagnostics LSP (Telescope)</span>
<span color='#f0883e' weight='bold'>[Neovim]</span> <span color='#e5c07b' weight='bold'>-                       </span> <span color='#adbac7'>Explorateur de fichiers Oil (dossier parent)</span>
<span color='#f0883e' weight='bold'>[Neovim]</span> <span color='#e5c07b' weight='bold'>Space + b + n / p       </span> <span color='#adbac7'>Buffer suivant / précédent</span>
<span color='#f0883e' weight='bold'>[Neovim]</span> <span color='#e5c07b' weight='bold'>Space + b + d           </span> <span color='#adbac7'>Fermer le buffer actif</span>
<span color='#f0883e' weight='bold'>[Neovim]</span> <span color='#e5c07b' weight='bold'>Space + s + v / h       </span> <span color='#adbac7'>Scinder la fenêtre verticalement / horizontalement</span>
<span color='#f0883e' weight='bold'>[Neovim]</span> <span color='#e5c07b' weight='bold'>Space + s + x           </span> <span color='#adbac7'>Fermer le split actif</span>
<span color='#f0883e' weight='bold'>[Neovim]</span> <span color='#e5c07b' weight='bold'>Space + f + m           </span> <span color='#adbac7'>Formater le fichier (LSP / Prettier)</span>
<span color='#f0883e' weight='bold'>[Neovim]</span> <span color='#e5c07b' weight='bold'>Space + m + p           </span> <span color='#adbac7'>Aperçu Markdown en direct dans le navigateur (Toggle)</span>
<span color='#f0883e' weight='bold'>[Neovim]</span> <span color='#e5c07b' weight='bold'>Space + q + n           </span> <span color='#adbac7'>Ouvrir la Quick Note Markdown du jour</span>
<span color='#f0883e' weight='bold'>[Neovim]</span> <span color='#e5c07b' weight='bold'>Space + g + s           </span> <span color='#adbac7'>Statut Git interactif (Telescope)</span>
<span color='#f0883e' weight='bold'>[Neovim]</span> <span color='#e5c07b' weight='bold'>Space + g + g           </span> <span color='#adbac7'>Ouvrir Lazygit dans un onglet dédié</span>
<span color='#f0883e' weight='bold'>[Neovim]</span> <span color='#e5c07b' weight='bold'>K                       </span> <span color='#adbac7'>Afficher la doc/signature du symbole (LSP Hover)</span>
<span color='#f0883e' weight='bold'>[Neovim]</span> <span color='#e5c07b' weight='bold'>g + d                   </span> <span color='#adbac7'>Aller à la définition (Code ou section Markdown)</span>
<span color='#f0883e' weight='bold'>[Neovim]</span> <span color='#e5c07b' weight='bold'>g + r                   </span> <span color='#adbac7'>Lister les références du symbole</span>
<span color='#f0883e' weight='bold'>[Neovim]</span> <span color='#e5c07b' weight='bold'>[ d  /  ] d             </span> <span color='#adbac7'>Diagnostic LSP précédent / suivant</span>
<span color='#d2a8ff' weight='bold'>[Nav]   </span> <span color='#e5c07b' weight='bold'>Ctrl + h / j / k / l    </span> <span color='#adbac7'>Navigation transparente unifiée Tmux &lt;-&gt; Neovim</span>
EOF
  '';
in
{
  home.packages = [ cheatsheetScript ];

  wayland.windowManager.sway = {
    enable = true;
    config = {
      modifier = mod;
      terminal = "ghostty";
      menu = "rofi -show drun";

      input = {
        "type:keyboard" = {
          xkb_layout = "us";
          xkb_numlock = "enabled";
        };
        "type:touchpad" = {
          tap = "enabled";
          natural_scroll = "enabled";
          dwt = "enabled";
        };
      };

      fonts = {
        names = [ "JetBrainsMono Nerd Font" ];
        size = 10.0;
      };

      gaps = {
        inner = 5;
        outer = 3;
        smartGaps = true;
      };

      window = {
        border = 2;
        titlebar = false;
      };

      floating = {
        criteria = [
          { title = "^Antigravity AI$"; }
          { app_id = "^pavucontrol$"; }
          { app_id = "^org\\.pulseaudio\\.pavucontrol$"; }
          { app_id = "^blueman-manager$"; }
          { app_id = "^(yubioath-flutter|com\\.yubico\\.yubioath)$"; }
          { app_id = "^zenity$"; }
        ];
      };

      colors = {
        focused = {
          border = "#539bf5";
          background = "#22272e";
          text = "#adbac7";
          indicator = "#539bf5";
          childBorder = "#539bf5";
        };
        focusedInactive = {
          border = "#444c56";
          background = "#22272e";
          text = "#768390";
          indicator = "#444c56";
          childBorder = "#444c56";
        };
        unfocused = {
          border = "#373e47";
          background = "#1c2128";
          text = "#768390";
          indicator = "#373e47";
          childBorder = "#373e47";
        };
        urgent = {
          border = "#e5534b";
          background = "#e5534b";
          text = "#ffffff";
          indicator = "#e5534b";
          childBorder = "#e5534b";
        };
      };

      keybindings = lib.mkOptionDefault {
        # Lancement applications & Cheat Sheet
        "${mod}+Return" = "exec ghostty";
        "${mod}+n" = "exec ghostty -e quicknote";
        "${mod}+t" = "exec waybar-todo add";
        "${mod}+Shift+t" = "exec waybar-todo menu";
        "${mod}+d" = "exec rofi -show drun";
        "${mod}+slash" = "exec ${cheatsheetScript}/bin/sway-cheatsheet";
        "${mod}+question" = "exec ${cheatsheetScript}/bin/sway-cheatsheet";
        "${mod}+b" = "exec firefox";
        "${mod}+Shift+g" = "exec goland";
        "${mod}+e" = "exec nautilus";
        "${mod}+Shift+y" = "exec ghostty -e yazi";
        "${mod}+a" = "exec ghostty --title='Antigravity AI' -e agy";
        "${mod}+Shift+q" = "kill";

        # Navigation Vim-like
        "${mod}+h" = "focus left";
        "${mod}+j" = "focus down";
        "${mod}+k" = "focus up";
        "${mod}+l" = "focus right";

        # Disposition & Mode Onglets (Tabbed layout)
        "${mod}+w" = "layout toggle tabbed split";
        "${mod}+s" = "layout toggle split";
        "${mod}+Tab" = "focus right";
        "${mod}+Shift+Tab" = "focus left";

        # Déplacement fenêtres Vim-like
        "${mod}+Shift+h" = "move left";
        "${mod}+Shift+j" = "move down";
        "${mod}+Shift+k" = "move up";
        "${mod}+Shift+l" = "move right";

        # Déplacement d'un workspace complet vers un autre écran
        "${mod}+o" = "move workspace to output next";
        "${mod}+Control+h" = "move workspace to output left";
        "${mod}+Control+j" = "move workspace to output down";
        "${mod}+Control+k" = "move workspace to output up";
        "${mod}+Control+l" = "move workspace to output right";
        "${mod}+Control+Left" = "move workspace to output left";
        "${mod}+Control+Down" = "move workspace to output down";
        "${mod}+Control+Up" = "move workspace to output up";
        "${mod}+Control+Right" = "move workspace to output right";

        # Captures d'écran avec slurp et wl-copy
        "${mod}+Shift+s" = "exec grim -g \"$(slurp)\" - | wl-copy";

        # Gestion réseau, Bluetooth et Audio
        "${mod}+Shift+w" = "exec networkmanager_dmenu";
        "${mod}+Shift+b" = "exec blueman-manager";
        "${mod}+Shift+v" = "exec pavucontrol";

        # Verrouillage écran manuel
        "${mod}+Escape" = "exec swaylock -f";

        # Contrôles matériels Audio (Pipewire via wpctl)
        "XF86AudioRaiseVolume" = "exec wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+";
        "XF86AudioLowerVolume" = "exec wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-";
        "XF86AudioMute" = "exec wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle";
        "XF86AudioMicMute" = "exec wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle";

        # Contrôles luminosité (brightnessctl)
        "XF86MonBrightnessUp" = "exec brightnessctl set +5%";
        "XF86MonBrightnessDown" = "exec brightnessctl set 5%-";
      };

      bars = [ ]; # Waybar gère la barre de statut

      # Assignation automatique des fenêtres aux workspaces dédiés
      assigns = {
        "2" = [
          { app_id = "^google-chrome.*$"; }
          { class = "^Google-chrome.*$"; }
        ];
        "4" = [
          { app_id = "^org\\.keepassxc\\.KeePassXC$"; }
          { class = "^KeePassXC$"; }
        ];
      };

      # Démarrage automatique de la session de travail
      startup = [
        # Applets de la barre système (Wi-Fi et Bluetooth)
        { command = "nm-applet --indicator"; }
        { command = "blueman-applet"; }
        # Workspace 1 : Terminal Ghostty
        { command = "swaymsg 'workspace number 1; exec ghostty'"; }
        # Workspace 2 : Google Chrome
        { command = "google-chrome"; }
        # Workspace 4 : KeePassXC
        { command = "keepassxc"; }
        # Focus final sur le workspace 1 (terminal prêt à travailler)
        { command = "swaymsg 'workspace number 1'"; }
      ];
    };

    extraConfig = ''
      # Alignement centré des titres dans les onglets et barres de fenêtres
      title_align center

      # Gestion intelligente du capot (Clamshell si écran externe branché, sinon verrouillage)
      bindswitch --reload --locked lid:on exec ${clamshellScript}
      bindswitch --reload --locked lid:off exec ${pkgs.sway}/bin/swaymsg output eDP-1 enable

      # Assignation résiliente des workspaces avec fallback vers l'écran interne du portable
      # Samsung C27F390 (gauche / principal horizontal)
      workspace 1 output "Samsung Electric Company C27F390 H4ZM502967" DP-8 DP-12 eDP-1
      workspace 2 output "Samsung Electric Company C27F390 H4ZM502967" DP-8 DP-12 eDP-1
      workspace 3 output "Samsung Electric Company C27F390 H4ZM502967" DP-8 DP-12 eDP-1
      workspace 4 output "Samsung Electric Company C27F390 H4ZM502967" DP-8 DP-12 eDP-1
      # HP E243i (droite / vertical portrait)
      workspace 5 output "HP Inc. HP E243i 6CM9171GF4" DP-10 DP-9 "Samsung Electric Company C27F390 H4ZM502967" eDP-1
      workspace 6 output "HP Inc. HP E243i 6CM9171GF4" DP-10 DP-9 "Samsung Electric Company C27F390 H4ZM502967" eDP-1
      workspace 7 output "HP Inc. HP E243i 6CM9171GF4" DP-10 DP-9 "Samsung Electric Company C27F390 H4ZM502967" eDP-1
      workspace 8 output "HP Inc. HP E243i 6CM9171GF4" DP-10 DP-9 "Samsung Electric Company C27F390 H4ZM502967" eDP-1
      workspace 10 output eDP-1
    '';
  };

  # Démon swayidle
  services.swayidle = {
    enable = true;
    events = {
      before-sleep = "${pkgs.swaylock-effects}/bin/swaylock -f";
      lock = "${pkgs.swaylock-effects}/bin/swaylock -f";
    };
    timeouts = [
      { timeout = 300; command = "${pkgs.sway}/bin/swaymsg 'output * power off'"; resumeCommand = "${pkgs.sway}/bin/swaymsg 'output * power on'"; }
      { timeout = 600; command = "${pkgs.swaylock-effects}/bin/swaylock -f"; }
    ];
  };
}
