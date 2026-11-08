# 💻 ThinkPad NixOS Platform

Configuration déclarative NixOS et Home-Manager basée sur **Nix Flakes**, optimisée pour un ThinkPad avec un workflow **100% clavier**.

---

## 🏗️ Architecture du Dépôt

```text
.
├── flake.nix                         # Point d'entrée déclaratif unifié
├── flake.lock                        # Arbre des dépendances verrouillées
├── Makefile                          # Commandes d'administration et de cycle de vie
├── nixos/
│   ├── deployments/
│   │   └── thinkpad/
│   │       ├── default.nix           # Point d'assemblage du système et de Home-Manager
│   │       ├── hardware-configuration.nix
│   │       └── disko.nix             # Partitionnement Disko (EFI + LUKS + ext4)
│   └── modules/
│       ├── system/                   # Modules NixOS machine
│       │   ├── core/                 # Boot, réseau, locales, utilisateur qsw
│       │   ├── security/             # sops-nix, PAM swaylock, polkit
│       │   ├── virtualization/       # Démon Docker
│       │   └── desktop/              # Sway système, PipeWire, polices
│       └── home/                     # Modules utilisateur Home-Manager
│           ├── common/               # Git, outils CLI SRE (k8s, terraform, gcloud, vault)
│           ├── shell/                # Zsh, Starship, direnv, fzf, zoxide, bat, eza
│           ├── terminal/             # Ghostty + Tmux (prefix Ctrl-a, tmux-resurrect)
│           ├── desktop/              # Sway config, Waybar, Rofi, Mako, swayidle, swaylock
│           └── neovim/               # Neovim modulaire en Lua (Oil, Telescope, LSPs SRE)
└── secrets/                          # Fichiers de secrets chiffrés avec SOPS
```

---

## ⚡ Commandes Usuelles (`Makefile`)

| Commande | Action |
| :--- | :--- |
| `make switch` | Rebuild et active la configuration sur le poste (`nixos-rebuild switch`) |
| `make test` | Teste la configuration dans la session courante sans l'ajouter au bootloader |
| `make vm` | Compile la machine virtuelle QEMU de test (`system.build.vm`) |
| `make vm-run` | Compile et lance la machine virtuelle QEMU de test en mode graphique |
| `make boot` | Compile et ajoute au bootloader pour le prochain démarrage |
| `make check` | Vérifie statiquement l'évaluation du Flake sans build (`nix flake check --no-build`) |
| `make update` | Met à jour le verrou de dépendances (`flake.lock`) |
| `make fmt` | Formate le code Nix avec `nixfmt` |
| `make gc` | Nettoie les anciennes générations et optimise le store |

---

## ⌨️ Aide-Mémoire des Raccourcis Clavier

### 1. Sway Window Manager (`Mod = Super`)

* `Super + Enter` : Ouvrir un terminal Ghostty
* `Super + b` : Ouvrir le navigateur sécurisé (**Firefox durci**)
* `Super + Shift + g` : Ouvrir l'EDI Go (**JetBrains GoLand**)
* `Super + e` : Ouvrir l'explorateur de fichiers graphique (**Nautilus**)
* `Super + Shift + y` : Ouvrir l'explorateur de fichiers terminal (**Yazi**)
* `Super + a` : Ouvrir une fenêtre flottante avec l'agent IA **Antigravity (`agy`)**
* `Super + d` : Lanceur d'applications Rofi (thème GitHub Dark Dimmed)
* `Super + Shift + q` : Fermer la fenêtre active
* `Super + h / j / k / l` : Déplacer le focus (gauche / bas / haut / droite)
* `Super + Shift + h / j / k / l` : Déplacer la fenêtre
* `Super + 1 .. 0` : Aller sur le workspace 1 à 10
* `Super + Shift + 1 .. 0` : Envoyer la fenêtre sur le workspace 1 à 10
* `Super + Shift + s` : Capture d'écran de zone (copiée dans le presse-papier via `grim` + `slurp`)
* `Super + Shift + w` : Menu **Wi-Fi** rapide via Rofi (`networkmanager_dmenu`)
* `Super + Shift + b` : Gestionnaire **Bluetooth** graphique (`blueman-manager`)
* `Super + Esc` : Verrouiller l'écran instantanément (`swaylock`)
* **Session de démarrage automatique** :
  * **Workspace 1** : Terminal Ghostty
  * **Workspace 2** : Google Chrome (assigné automatiquement)
  * **Workspace 3** : Espace libre
  * **Workspace 4** : KeePassXC (assigné automatiquement)
  * **Focus initial** : Workspace 1 (terminal actif)
* **Touches multimédias** : Volume via `wpctl`, luminosité via `brightnessctl`
* **Réseau & Bluetooth au clavier dans le terminal** :
  * `wifi` : Ouvre `nmtui` pour gérer les connexions Wi-Fi en mode texte
  * `bt` : Ouvre `bluetui` pour appairer et connecter les appareils Bluetooth au clavier
* **Gestion multi-écran & Dock** :
  * Profils dynamiques **Kanshi** (`undocked`, `docked-triple`, `docked-clamshell`)
  * Mode **Clamshell** intelligent : si un écran externe est branché, fermer le capot éteint uniquement l'écran du ThinkPad et conserve le poste actif. Si aucun écran externe n'est présent, verrouillage automatique `swaylock`.
  * Utilitaire graphique `wdisplays` pour ajuster à la souris en réunion / vidéo-projecteur.

### 2. Tmux (`Préfixe = Ctrl-a`)

* `t` *(commande shell)* : S'attache ou crée la session principale (`home` et `dotfiles`)
* `tcs` *(commande shell)* : Sélecteur de projet interactif `fzf` dans `~/dev/` créant automatiquement 4 fenêtres :
  * `1:vim` (éditeur)
  * `2:git` (gestion git)
  * `3:ia` (agent `agy` démarré automatiquement)
  * `4:shell` (terminal de compilation)
* `Ctrl-a + a` : **Popup flottante de l'agent IA (`agy`)** dans le répertoire courant du projet
* `Ctrl-a + |` : Scinder le panneau verticalement (conserve le répertoire courant)
* `Ctrl-a + -` : Scinder le panneau horizontalement (conserve le répertoire courant)
* `Ctrl-h / j / k / l` : Navigation fluide transparente entre fenêtres Neovim et panneaux Tmux
* `Ctrl-a + H / J / K / L` : Redimensionner le panneau actif
* `Ctrl-a + r` : Recharger la configuration Tmux à chaud
* `Ctrl-a + Ctrl-s` : Sauvegarder la session Tmux (`tmux-resurrect`)
* `Ctrl-a + Ctrl-r` : Restaurer la session Tmux (`tmux-resurrect`)

### 3. Neovim (`Leader = Espace`)

* `jj` ou `jk` *(en insertion)* : Sortir instantanément en mode normal
* `Tab` / `Shift + Tab` : Passer à l'**onglet suivant / précédent** (façon VSCode)
* `<leader>x` / `<leader>bd` : Fermer l'onglet actif
* `<leader>be` : Saut direct sur un onglet via lettre (*BufferLinePick*)
* `<leader>bX` : Fermer tous les autres onglets
* `<leader>ai` : **Basculer le terminal flottant IA (`agy`)** avec synchronisation et `autoread` instantané
* `<leader>gg` : Ouvrir **Lazygit** dans un onglet Neovim dédié
* `<leader>gs` / `<leader>gc` / `<leader>gb` : Git Status / Commits / Branches via Telescope
* `-` : Ouvrir **Oil.nvim** pour naviguer dans l'arborescence (`q` ou `Échap` pour fermer sans ouvrir)
* `<leader>ff` : Recherche de fichiers (**Telescope**)
* `<leader>fg` : Recherche plein texte (**Live Grep**)
* `<leader>fb` : Liste des buffers ouverts
* `<leader>fd` : Diagnostics LSP du projet
* `<leader>bn` / `<leader>bp` : Buffer suivant / précédent
* `<leader>bd` : Fermer le buffer courant
* `Ctrl-h / j / k / l` : Traverser les splits Neovim et Tmux
* **Surbrillance automatique** : Highlight visuel immédiat lors de la copie (`yank`)
* `Ctrl-h / j / k / l` : Traverser les splits Neovim et Tmux
* **LSP** :
  * `gd` : Aller à la définition
  * `gr` : Trouver les références
  * `K` : Documentation contextuelle (Hover)
  * `<leader>ca` : Code action
  * `<leader>rn` : Renommer le symbole
  * `<leader>fm` : Formater le fichier (Go, Python, Nix, Terraform)

---

### 🎨 Thème et Cohérence Visuelle : GitHub Dark Dimmed

L'environnement complet est harmonisé sous la palette **GitHub Dark Dimmed** :
* **Ghostty** : Thème natif `GitHub Dark Dimmed`.
* **Neovim** : `github-nvim-theme` (`github_dark_dimmed`), avec intégration automatique dans Lualine et Bufferline.
* **Tmux** : Barre d'état personnalisée aux couleurs GitHub (`#22272e`, `#adbac7`, `#539bf5`).
* **Sway / Waybar / Rofi / Mako / Swaylock** : Bordures et accents bleu GitHub (`#539bf5`), alertes rouges (`#e5534b`), fonds subtils (`#1c2128` / `#22272e`).
* **CLI (Yazi, Lazygit, Starship, Bat)** : Palette ANSI 16 couleurs du terminal avec support complet des polices Nerd Font.
