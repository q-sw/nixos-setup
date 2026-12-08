{ pkgs, ... }:

{
  programs.neovim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;
    withRuby = false;
    withPython3 = true;

    plugins = with pkgs.vimPlugins; [
      # Thème & UI
      github-nvim-theme
      bufferline-nvim
      lualine-nvim
      nvim-web-devicons
      gitsigns-nvim

      # Navigation & Tiling
      vim-tmux-navigator
      oil-nvim
      telescope-nvim
      telescope-fzf-native-nvim
      plenary-nvim

      # Treesitter
      nvim-treesitter.withAllGrammars

      # LSP & Complétion
      nvim-lspconfig
      nvim-cmp
      cmp-nvim-lsp
      cmp-buffer
      cmp-path
      luasnip
      cmp_luasnip

      # Markdown
      render-markdown-nvim
      markdown-preview-nvim
    ];

    extraPackages = with pkgs; [
      # LSPs
      gopls
      pyright
      nil
      terraform-ls
      yaml-language-server
      dockerfile-language-server
      marksman
      bash-language-server
      ansible-language-server

      # Formatters & Linters
      ruff
      golangci-lint
      nixfmt
      statix
      prettier
      shfmt
      shellcheck
      ansible-lint

      # Outils CLI requis par Telescope / Treesitter
      ripgrep
      fd
      gcc
    ];
  };

  # Déploiement de la configuration Lua modulaire
  xdg.configFile."nvim/init.lua".source = ./init.lua;
  xdg.configFile."nvim/lua".source = ./lua;
}
