-- Configuration Tree-sitter compatible nvim-treesitter legacy (<0.10) et modern (>=0.10)
local ok_configs, configs = pcall(require, "nvim-treesitter.configs")
if ok_configs then
  configs.setup({
    highlight = {
      enable = true,
      additional_vim_regex_highlighting = false,
    },
    indent = {
      enable = true,
    },
  })
else
  local ok_ts, ts = pcall(require, "nvim-treesitter")
  if ok_ts then
    ts.setup({})
  end
end

-- Activation native du surlignage Tree-sitter pour les buffers ayant un parseur disponible
vim.api.nvim_create_autocmd("FileType", {
  callback = function(args)
    pcall(vim.treesitter.start, args.buf)
  end,
})
