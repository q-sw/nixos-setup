local ok_render, render_markdown = pcall(require, "render-markdown")
if ok_render then
  render_markdown.setup({
    heading = {
      enabled = true,
      sign = true,
      icons = { "󰲡 ", "󰲣 ", "󰲥 ", "󰲧 ", "󰲩 ", "󰲫 " },
    },
    code = {
      enabled = true,
      sign = false,
      style = "full",
      width = "block",
      left_pad = 2,
      right_pad = 2,
    },
    bullet = {
      enabled = true,
      icons = { "●", "○", "◆", "◇" },
    },
    checkbox = {
      enabled = true,
    },
    pipe_table = {
      enabled = true,
      style = "full",
      cell = "padded",
    },
  })
end

-- Configuration et raccourcis pour markdown-preview
vim.g.mkdp_auto_close = 1
vim.g.mkdp_theme = "dark"

vim.keymap.set("n", "<leader>mp", "<cmd>MarkdownPreviewToggle<cr>", { desc = "Markdown: Aperçu navigateur (Toggle)" })
