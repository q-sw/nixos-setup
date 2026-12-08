local autocmd = vim.api.nvim_create_autocmd
local augroup = vim.api.nvim_create_augroup

-- Flash visuel lors de la copie (yank)
autocmd("TextYankPost", {
  group = augroup("highlight_yank", { clear = true }),
  callback = function()
    vim.highlight.on_yank({ higroup = "IncSearch", timeout = 150 })
  end,
})

-- Restauration de la position du curseur
autocmd("BufReadPost", {
  group = augroup("restore_cursor", { clear = true }),
  callback = function(args)
    local mark = vim.api.nvim_buf_get_mark(args.buf, '"')
    local line_count = vim.api.nvim_buf_line_count(args.buf)
    if mark[1] > 0 and mark[1] <= line_count then
      pcall(vim.api.nvim_win_set_cursor, 0, mark)
    end
  end,
})

-- Suppression des espaces en fin de ligne avant enregistrement (sauf Markdown où 2 espaces créent un retour à la ligne)
autocmd("BufWritePre", {
  group = augroup("trim_whitespace", { clear = true }),
  pattern = "*",
  callback = function()
    if vim.bo.filetype ~= "markdown" then
      local cursor = vim.api.nvim_win_get_cursor(0)
      vim.cmd([[%s/\s\+$//e]])
      pcall(vim.api.nvim_win_set_cursor, 0, cursor)
    end
  end,
})

local function format_with_cmd(cmd)
  local view = vim.fn.winsaveview()
  vim.cmd("%!" .. cmd)
  if vim.v.shell_error ~= 0 then
    vim.cmd("undo")
  end
  vim.fn.winrestview(view)
end

-- Formatage automatique à la sauvegarde (LSP + formatters CLI dédiés)
autocmd("BufWritePre", {
  group = augroup("autoformat", { clear = true }),
  pattern = "*",
  callback = function(args)
    local ft = vim.bo[args.buf].filetype
    if ft == "markdown" or ft == "yaml" or ft == "yaml.ansible" then
      if vim.fn.executable("prettier") == 1 then
        format_with_cmd("prettier --stdin-filepath %")
      else
        vim.lsp.buf.format({ bufnr = args.buf, async = false, timeout_ms = 2000 })
      end
      return
    end
    if (ft == "sh" or ft == "bash") and vim.fn.executable("shfmt") == 1 then
      format_with_cmd("shfmt -i 2 -ci -")
      return
    end
    local clients = vim.lsp.get_clients({ bufnr = args.buf, method = "textDocument/formatting" })
    if #clients > 0 then
      vim.lsp.buf.format({ bufnr = args.buf, async = false, timeout_ms = 2000 })
    end
  end,
})

-- Rechargement automatique des fichiers modifiés par agy (FocusGained / BufEnter)
autocmd({ "FocusGained", "BufEnter", "CursorHold" }, {
  group = augroup("auto_read_check", { clear = true }),
  command = "if mode() != 'c' | checktime | endif",
})
