return {
  {
    'mfussenegger/nvim-lint',
    event = { 'BufReadPost', 'BufWritePost', 'InsertLeave' },
    config = function()
      local lint = require('lint')

      lint.linters_by_ft = {
        python = { 'ruff' },
        sh = { 'shellcheck' },
        javascript = { 'eslint_d' },
        typescript = { 'eslint_d' },
        javascriptreact = { 'eslint_d' },
        typescriptreact = { 'eslint_d' },
      }

      local group = vim.api.nvim_create_augroup('nvim-lint', { clear = true })

      local function run()
        lint.try_lint()
      end

      local timer = vim.uv.new_timer()
      local function debounced_lint()
        timer:start(100, 0, function()
          timer:stop()
          vim.schedule(run)
        end)
      end

      vim.api.nvim_create_autocmd({ 'BufReadPost', 'BufWritePost', 'InsertLeave' }, {
        group = group,
        callback = debounced_lint,
      })
    end,
  },
}
