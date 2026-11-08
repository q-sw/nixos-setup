local map = vim.keymap.set

-- Sortie rapide du mode insertion (jk ou jj)
map("i", "jk", "<Esc>", { desc = "Quitter le mode insertion (jk)" })
map("i", "jj", "<Esc>", { desc = "Quitter le mode insertion (jj)" })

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

-- Quick Note Markdown du jour
map("n", "<leader>qn", function()
  local today = os.date("%Y-%m-%d")
  local dir = vim.fn.expand("~/Documents")
  local file = dir .. "/" .. today .. ".md"
  if vim.fn.filereadable(file) == 0 then
    vim.fn.mkdir(dir, "p")
    local lines = {
      "# Note du " .. os.date("%d/%m/%Y"),
      "",
      "## Notes",
      "",
      "- ",
    }
    vim.fn.writefile(lines, file)
  end
  vim.cmd("edit " .. vim.fn.fnameescape(file))
end, { desc = "Ouvrir la Quick Note du jour" })

-- Raccourcis Telescope
map("n", "<leader>ff", "<cmd>Telescope find_files<CR>", { desc = "Rechercher fichiers" })
map("n", "<leader>fg", "<cmd>Telescope live_grep<CR>", { desc = "Rechercher texte (grep)" })
map("n", "<leader>fb", "<cmd>Telescope buffers<CR>", { desc = "Rechercher buffers" })
map("n", "<leader>fh", "<cmd>Telescope help_tags<CR>", { desc = "Aide Neovim" })
map("n", "<leader>fd", "<cmd>Telescope diagnostics<CR>", { desc = "Diagnostics LSP" })

-- Raccourcis Git Telescope & Lazygit
map("n", "<leader>gs", "<cmd>Telescope git_status<CR>", { desc = "Git Status" })
map("n", "<leader>gc", "<cmd>Telescope git_commits<CR>", { desc = "Git Commits" })
map("n", "<leader>gb", "<cmd>Telescope git_branches<CR>", { desc = "Git Branches" })
map("n", "<leader>gg", "<cmd>tabnew | terminal lazygit<CR>", { desc = "Ouvrir Lazygit" })

-- Surbrillance automatique lors d'une copie (Yank)
vim.api.nvim_create_autocmd("TextYankPost", {
  desc = "Surbrillance lors de la copie de texte",
  group = vim.api.nvim_create_augroup("highlight-yank", { clear = true }),
  callback = function()
    vim.highlight.on_yank({ timeout = 200 })
  end,
})
