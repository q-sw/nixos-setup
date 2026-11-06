local lspconfig = require("lspconfig")
local capabilities = require("cmp_nvim_lsp").default_capabilities()

-- Callback commun lors de l'attachement d'un LSP
local on_attach = function(_, bufnr)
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
end

-- Configuration Go (gopls)
lspconfig.gopls.setup({
  capabilities = capabilities,
  on_attach = on_attach,
  settings = {
    gopls = {
      gofumpt = true,
      staticcheck = true,
      analyses = {
        unusedparams = true,
      },
    },
  },
})

-- Configuration Python (pyright)
lspconfig.pyright.setup({
  capabilities = capabilities,
  on_attach = on_attach,
})

-- Configuration Nix (nil)
lspconfig.nil_ls.setup({
  capabilities = capabilities,
  on_attach = on_attach,
  settings = {
    ["nil"] = {
      formatting = {
        command = { "nixfmt" },
      },
    },
  },
})

-- Configuration Terraform (terraformls)
lspconfig.terraformls.setup({
  capabilities = capabilities,
  on_attach = on_attach,
})

-- Configuration YAML / Kubernetes (yamlls)
lspconfig.yamlls.setup({
  capabilities = capabilities,
  on_attach = on_attach,
  settings = {
    yaml = {
      schemas = {
        kubernetes = "*.k8s.yaml",
      },
    },
  },
})

-- Configuration Docker (dockerls)
lspconfig.dockerls.setup({
  capabilities = capabilities,
  on_attach = on_attach,
})
