local capabilities = require("cmp_nvim_lsp").default_capabilities()

-- Configuration des raccourcis claviers lors de l'attachement d'un serveur LSP
vim.api.nvim_create_autocmd("LspAttach", {
  desc = "Configuration des raccourcis claviers LSP",
  callback = function(args)
    local bufnr = args.buf
    local map = function(mode, lhs, rhs, desc)
      vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = "LSP: " .. desc })
    end

    map("n", "gd", vim.lsp.buf.definition, "Aller à la définition")
    map("n", "gr", require("telescope.builtin").lsp_references, "Afficher les références")
    map("n", "gi", vim.lsp.buf.implementation, "Aller à l'implémentation")
    map("n", "K", vim.lsp.buf.hover, "Afficher la documentation (Hover)")
    map("n", "<leader>ca", vim.lsp.buf.code_action, "Actions de code")
    map("n", "<leader>rn", vim.lsp.buf.rename, "Renommer le symbole")
    map("n", "<leader>fm", function()
      vim.lsp.buf.format({ async = true })
    end, "Formater le document")

    map("n", "[d", vim.diagnostic.goto_prev, "Diagnostic précédent")
    map("n", "]d", vim.diagnostic.goto_next, "Diagnostic suivant")
    map("n", "<leader>d", vim.diagnostic.open_float, "Afficher diagnostic flottant")
  end,
})

-- Configuration des serveurs LSP
local servers = {
  gopls = {
    settings = {
      gopls = {
        gofumpt = true,
        staticcheck = true,
        analyses = {
          unusedparams = true,
        },
      },
    },
  },
  pyright = {},
  ruff = {
    on_attach = function(client)
      -- Laisser pyright gérer le hover pour éviter les doublons
      client.server_capabilities.hoverProvider = false
    end,
  },
  nil_ls = {
    settings = {
      ["nil"] = {
        formatting = {
          command = { "nixfmt" },
        },
      },
    },
  },
  terraformls = {},
  yamlls = {
    settings = {
      yaml = {
        schemas = {
          kubernetes = "*.k8s.yaml",
        },
      },
    },
  },
  dockerls = {},
  marksman = {},
  bashls = {},
  ansiblels = {},
}

-- Activation via l'API native Neovim 0.11+ (vim.lsp.config) avec repli lspconfig legacy
for name, config in pairs(servers) do
  config.capabilities = capabilities

  if vim.lsp and vim.lsp.config and vim.lsp.enable then
    vim.lsp.config(name, config)
    vim.lsp.enable(name)
  else
    local ok, lspconfig = pcall(require, "lspconfig")
    if ok and lspconfig[name] then
      lspconfig[name].setup(config)
    end
  end
end
