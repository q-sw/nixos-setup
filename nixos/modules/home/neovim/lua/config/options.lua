local opt = vim.opt

-- Numéros de ligne relatifs
opt.number = true
opt.relativenumber = true

-- Indentation et tabulations (2 espaces par défaut)
opt.tabstop = 2
opt.shiftwidth = 2
opt.expandtab = true
opt.autoindent = true
opt.smartindent = true

-- Recherche
opt.ignorecase = true
opt.smartcase = true
opt.hlsearch = true
opt.incsearch = true

-- Comportement fenêtres & curseur
opt.wrap = false
opt.scrolloff = 8
opt.sidescrolloff = 8
opt.cursorline = true
opt.signcolumn = "yes"
opt.splitright = true
opt.splitbelow = true

-- Couleurs et performance
opt.termguicolors = true
opt.updatetime = 250
opt.timeoutlen = 300
opt.clipboard = "unnamedplus" -- synchronisation Wayland wl-clipboard
opt.autoread = true -- rechargement automatique des fichiers modifiés par agy / externe

-- Fichiers temporaires
opt.swapfile = false
opt.backup = false
opt.undofile = true
opt.undodir = vim.fn.expand("~/.local/state/nvim/undo")
