return {
    {
      'mason-org/mason-lspconfig.nvim',
      opts = {
        ensure_installed = {
          'lua_ls',        -- Neovim/Lua config
          'ts_ls',         -- TypeScript / JavaScript
          'pyright',       -- Python
          'rust_analyzer', -- Rust
          'bashls',        -- Bash/shell
          'jsonls',        -- JSON
          'yamlls',        -- YAML
          'html',          -- HTML
          'cssls',         -- CSS
          'marksman',
          'clangd',
          'kotlin_lsp',
        },
        automatic_enable = {
          exclude = { 'kotlin_language_server' },
        },
      },
      dependencies = {
        { 'mason-org/mason.nvim', opts = {} },
        'neovim/nvim-lspconfig',
      },
    },
    -- Optional: tune lua_ls for your nvim config
    {
      'neovim/nvim-lspconfig',
      config = function()
        vim.lsp.config('lua_ls', {
          settings = {
            Lua = {
              diagnostics = { globals = { 'vim' } },
            },
          },
        })
      end,
    },
    {
      "nvim-treesitter/nvim-treesitter",
      build = ":TSUpdate",
      config = function()
        require("nvim-treesitter.configs").setup({
          ensure_installed = { "lua", "python", "javascript", "typescript", "tsx", "json", "html", "css" },
          auto_install = true,
          highlight = { enable = true },
          indent = { enable = true },
        })
      end,
    },
}
