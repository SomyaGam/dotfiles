return {
  {
    'saghen/blink.cmp',
    version = '*',
    opts = {
      keymap = { preset = 'default' },
      completion = { documentation = { auto_show = true } },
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
