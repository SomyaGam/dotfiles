return {
  {
    'saghen/blink.cmp',
    version = '*',
    dependencies = { 'rafamadriz/friendly-snippets' },
    opts = {
      keymap = { preset = 'default' },
      completion = {
        documentation = { auto_show = true },
        ghost_text = { enabled = true },
      },
      sources = { default = { 'lsp', 'path', 'snippets', 'buffer' } },
    },
  },

  -- Free Cursor-like AI ghost text
  {
    'supermaven-inc/supermaven-nvim',
    event = 'InsertEnter',
    config = function()
      require('supermaven-nvim').setup({
        keymaps = {
          accept_suggestion = '<Tab>',
          clear_suggestion = '<C-]>',
          accept_word = '<C-j>',
        },
        ignore_filetypes = {},
        color = {
          suggestion_color = '#808080',
          cterm = 244,
        },
        log_level = 'info',
        disable_inline_completion = false,
      })
    end,
  },

  {
    'yetone/avante.nvim',
    build = 'make',
    dependencies = {
      'nvim-lua/plenary.nvim',
      'MunifTanjim/nui.nvim',
    },
    opts = {
      provider = 'claude',
    },
  },
}
