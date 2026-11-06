local map = vim.keymap.set

-- Sortie rapide du mode insertion
map("i", "jk", "<Esc>", { desc = "Quitter le mode insertion" })

-- Déplacement de lignes sélectionnées en mode visuel (J / K)
map("v", "J", ":m '>+1<CR>gv=gv", { desc = "Déplacer la sélection vers le bas" })
map("v", "K", ":m '<-2<CR>gv=gv", { desc = "Déplacer la sélection vers le haut" })

-- Conservation du curseur au centre lors du défilement
map("n", "<C-d>", "<C-d>zz", { desc = "Scroll bas centré" })
map("n", "<C-u>", "<C-u>zz", { desc = "Scroll haut centré" })
map("n", "n", "nzzzv", { desc = "Occurence suivante centrée" })
map("n", "N", "Nzzzv", { desc = "Occurence précédente centrée" })

-- Effacer la surbrillance de recherche avec Esc
map("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Effacer surbrillance recherche" })

-- Navigation entre buffers
map("n", "<leader>bn", "<cmd>bnext<CR>", { desc = "Buffer suivant" })
map("n", "<leader>bp", "<cmd>bprevious<CR>", { desc = "Buffer précédent" })
map("n", "<leader>bd", "<cmd>bdelete<CR>", { desc = "Fermer buffer courant" })

-- Gestion des fenêtres (splits)
map("n", "<leader>sv", "<cmd>vsplit<CR>", { desc = "Split vertical" })
map("n", "<leader>sh", "<cmd>split<CR>", { desc = "Split horizontal" })
map("n", "<leader>sx", "<cmd>close<CR>", { desc = "Fermer le split" })

-- Raccourci explorateur de fichiers Oil
map("n", "-", "<cmd>Oil<CR>", { desc = "Ouvrir l'explorateur Oil (dossier parent)" })

-- Raccourcis Telescope
map("n", "<leader>ff", "<cmd>Telescope find_files<CR>", { desc = "Rechercher fichiers" })
map("n", "<leader>fg", "<cmd>Telescope live_grep<CR>", { desc = "Rechercher texte (grep)" })
map("n", "<leader>fb", "<cmd>Telescope buffers<CR>", { desc = "Rechercher buffers" })
map("n", "<leader>fh", "<cmd>Telescope help_tags<CR>", { desc = "Aide Neovim" })
map("n", "<leader>fd", "<cmd>Telescope diagnostics<CR>", { desc = "Diagnostics LSP" })
