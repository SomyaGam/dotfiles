return {
  {
    'stevearc/conform.nvim',
    event = { 'BufWritePre' },
    cmd = 'ConformInfo',
    keys = {
      {
        '<leader>cf',
        function()
          require('conform').format({ async = false, timeout_ms = 3000 })
        end,
        desc = 'Format buffer',
      },
    },
    opts = {
      formatters_by_ft = {
        -- Prefer cargo stylua (~/.cargo/bin). Mason's prebuilt needs glibc >= 2.32.
        lua = { 'stylua' },
        fish = { 'fish_indent' },
        sh = { 'shfmt' },
      },
      formatters = {
        stylua = {
          command = vim.fn.expand('~/.cargo/bin/stylua'),
        },
      },
      default_format_opts = {
        timeout_ms = 3000,
        lsp_format = 'fallback',
      },
    },
    config = function(_, opts)
      -- Fall back if cargo stylua isn't available
      if vim.fn.executable(opts.formatters.stylua.command) ~= 1 then
        opts.formatters.stylua = nil
        opts.formatters_by_ft.lua = {}
        opts.default_format_opts.lsp_format = 'prefer'
      end

      require('conform').setup(opts)
      vim.api.nvim_create_autocmd('BufWritePre', {
        group = vim.api.nvim_create_augroup('conform', { clear = true }),
        callback = function(args)
          require('conform').format({ bufnr = args.buf, async = false, timeout_ms = 3000 })
        end,
      })
    end,
  },
}
