-- Leader key configurée sur Espace
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Chargement de la configuration de base
require("config.options")
require("config.keymaps")
require("config.autocmds")

-- Chargement des modules de plugins
require("plugins.theme")
require("plugins.bufferline")
require("plugins.oil")
require("plugins.telescope")
require("plugins.treesitter")
require("plugins.lsp")
require("plugins.cmp")
require("plugins.ui")
require("plugins.ai")
require("plugins.markdown")
