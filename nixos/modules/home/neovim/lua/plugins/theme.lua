require("github-theme").setup({
  options = {
    transparent = false,
    styles = {
      comments = "italic",
      keywords = "bold",
      types = "italic,bold",
    },
    inverse = {
      match_paren = false,
      visual = false,
      search = false,
    },
    darken = {
      floats = true,
      sidebars = {
        enable = true,
        list = { "qf", "vista_kind", "terminal", "packer" },
      },
    },
    modules = {
      cmp = true,
      diagnostic = {
        enable = true,
        background = true,
      },
      gitsigns = true,
      native_lsp = {
        enable = true,
        background = true,
      },
      telescope = true,
      treesitter = true,
    },
  },
})

vim.cmd.colorscheme("github_dark_dimmed")
