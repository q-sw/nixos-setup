local map = vim.keymap.set

local agy_buf = nil
local agy_win = nil

-- Basculer la fenêtre flottante de l'agent Antigravity CLI (agy)
local function toggle_agy()
  if agy_win and vim.api.nvim_win_is_valid(agy_win) then
    vim.api.nvim_win_close(agy_win, true)
    agy_win = nil
    return
  end

  local width = math.floor(vim.o.columns * 0.85)
  local height = math.floor(vim.o.lines * 0.85)
  local col = math.floor((vim.o.columns - width) / 2)
  local row = math.floor((vim.o.lines - height) / 2)

  if not agy_buf or not vim.api.nvim_buf_is_valid(agy_buf) then
    agy_buf = vim.api.nvim_create_buf(false, true)
    agy_win = vim.api.nvim_open_win(agy_buf, true, {
      relative = "editor",
      width = width,
      height = height,
      col = col,
      row = row,
      style = "minimal",
      border = "rounded",
      title = " 🤖 Antigravity AI (agy) ",
      title_pos = "center",
    })
    vim.fn.termopen("agy")
  else
    agy_win = vim.api.nvim_open_win(agy_buf, true, {
      relative = "editor",
      width = width,
      height = height,
      col = col,
      row = row,
      style = "minimal",
      border = "rounded",
      title = " 🤖 Antigravity AI (agy) ",
      title_pos = "center",
    })
  end
  vim.cmd("startinsert")
end

-- Raccourci Neovim pour ouvrir/fermer le terminal AI
map({ "n", "t" }, "<leader>ai", toggle_agy, { desc = "Basculer le terminal IA (agy)" })
