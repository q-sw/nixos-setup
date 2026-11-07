local bufferline = require("bufferline")

bufferline.setup({
  options = {
    mode = "buffers",
    numbers = "none",
    close_command = "bdelete! %d",
    right_mouse_command = "bdelete! %d",
    indicator = {
      style = "underline",
    },
    buffer_close_icon = "󰅖",
    modified_icon = "●",
    close_icon = "",
    left_trunc_marker = "",
    right_trunc_marker = "",
    max_name_length = 25,
    max_prefix_length = 15,
    truncate_names = true,
    tab_size = 20,
    diagnostics = "nvim_lsp",
    diagnostics_update_in_insert = false,
    offsets = {
      {
        filetype = "oil",
        text = "Explorateur de Fichiers (Oil)",
        highlight = "Directory",
        text_align = "left",
      },
    },
    show_buffer_icons = true,
    show_buffer_close_icons = true,
    show_close_icon = false,
    show_tab_indicators = true,
    separator_style = "thin",
    always_show_bufferline = true,
  },
  highlights = (function()
    local ok_special, ctp_special = pcall(require, "catppuccin.special.bufferline")
    if ok_special and ctp_special.get_theme then
      return ctp_special.get_theme()
    end
    local ok_legacy, ctp_legacy = pcall(require, "catppuccin.groups.integrations.bufferline")
    if ok_legacy and ctp_legacy.get then
      return ctp_legacy.get()
    end
    return nil
  end)(),
})

local map = vim.keymap.set

-- Navigation rapide entre onglets au clavier (Tab / Shift-Tab en mode normal)
map("n", "<Tab>", "<cmd>BufferLineCycleNext<CR>", { desc = "Onglet suivant" })
map("n", "<S-Tab>", "<cmd>BufferLineCyclePrev<CR>", { desc = "Onglet précédent" })

-- Raccourcis complémentaires pour les buffers
map("n", "<leader>bn", "<cmd>BufferLineCycleNext<CR>", { desc = "Onglet suivant" })
map("n", "<leader>bp", "<cmd>BufferLineCyclePrev<CR>", { desc = "Onglet précédent" })
map("n", "<leader>x", "<cmd>bdelete<CR>", { desc = "Fermer l'onglet actif" })
map("n", "<leader>bd", "<cmd>bdelete<CR>", { desc = "Fermer l'onglet actif" })
map("n", "<leader>bX", "<cmd>BufferLineCloseOthers<CR>", { desc = "Fermer tous les autres onglets" })
map("n", "<leader>be", "<cmd>BufferLinePick<CR>", { desc = "Saut direct sur un onglet (Pick)" })
