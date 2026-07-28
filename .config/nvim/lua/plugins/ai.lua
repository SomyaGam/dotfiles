return {
  {
    'saghen/blink.cmp',
    version = '*',
    dependencies = { 'rafamadriz/friendly-snippets' },
    opts = {
      keymap = { preset = 'default' },
      completion = { documentation = { auto_show = true } },
      sources = { default = {'lsp','path','snippets','buffer' } }
   },
  },
  {
  'yetone/avante.nvim',
  build = 'make',
  dependencies = {
    'nvim-lua/plenary.nvim',
    'MunifTanjim/nui.nvim',
  },
  opts = {
    provider = 'claude', -- or 'openai', 'copilot'
  },
}
}
