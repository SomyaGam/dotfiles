return {
  {
    'mason-org/mason.nvim',
    cmd = 'Mason',
    keys = { { '<leader>cm', '<cmd>Mason<cr>', desc = 'Mason' } },
    build = ':MasonUpdate',
    opts = {
      ensure_installed = {
        'shfmt',
        'shellcheck',
        'ruff',
        -- tree-sitter-cli / stylua: use brew/cargo — Mason prebuilts need glibc >= 2.32
        'debugpy',
        'js-debug-adapter',
        'codelldb',
      },
    },
    config = function(_, opts)
      require('mason').setup(opts)

      local mr = require('mason-registry')
      mr:on('package:install:success', function()
        vim.defer_fn(function()
          local buf = vim.api.nvim_get_current_buf()
          if vim.api.nvim_buf_is_valid(buf) then
            vim.api.nvim_exec_autocmds('FileType', { buffer = buf, modeline = false })
          end
        end, 100)
      end)

      mr.refresh(function()
        for _, tool in ipairs(opts.ensure_installed or {}) do
          local ok, p = pcall(mr.get_package, tool)
          if ok and p and not p:is_installed() and not p:is_installing() then
            p:install()
          end
        end
      end)
    end,
  },
  {
    'mason-org/mason-lspconfig.nvim',
    opts = {
      ensure_installed = {
        'lua_ls',
        'ts_ls',
        'pyright',
        'rust_analyzer',
        'bashls',
        'jsonls',
        'yamlls',
        'html',
        'cssls',
        'marksman',
        'clangd',
        'kotlin_lsp',
      },
      -- stylua is a formatter, not an LSP — mason installs it and nvim-lspconfig
      -- maps it to `stylua --lsp`, which crashes on older glibc
      automatic_enable = {
        exclude = { 'kotlin_language_server', 'stylua' },
      },
    },
    dependencies = {
      'mason-org/mason.nvim',
      'neovim/nvim-lspconfig',
    },
  },
  {
    'neovim/nvim-lspconfig',
    event = { 'BufReadPre', 'BufNewFile' },
    config = function()
      vim.diagnostic.config({
        underline = true,
        update_in_insert = false,
        virtual_text = {
          spacing = 4,
          prefix = '●',
          source = 'if_many',
        },
        severity_sort = true,
        signs = {
          text = {
            [vim.diagnostic.severity.ERROR] = ' ',
            [vim.diagnostic.severity.WARN] = ' ',
            [vim.diagnostic.severity.HINT] = ' ',
            [vim.diagnostic.severity.INFO] = ' ',
          },
        },
      })

      vim.lsp.config('*', {
        capabilities = {
          workspace = {
            fileOperations = {
              didRename = true,
              willRename = true,
            },
          },
        },
      })

      -- Match LazyVim: never auto-start stylua as an LSP client
      vim.lsp.config('stylua', { enabled = false })

      vim.lsp.config('lua_ls', {
        settings = {
          Lua = {
            workspace = { checkThirdParty = false },
            diagnostics = { globals = { 'vim' } },
            completion = { callSnippet = 'Replace' },
            hint = {
              enable = true,
              setType = false,
              paramType = true,
              paramName = 'Disable',
              semicolon = 'Disable',
              arrayIndex = 'Disable',
            },
          },
        },
      })

      -- Inlay hints (LazyVim pattern)
      Snacks.util.lsp.on({ method = 'textDocument/inlayHint' }, function(buf)
        if
          vim.api.nvim_buf_is_valid(buf)
          and vim.bo[buf].buftype == ''
          and vim.bo[buf].filetype ~= 'vue'
        then
          vim.lsp.inlay_hint.enable(true, { bufnr = buf })
        end
      end)

      -- LSP folds when supported
      Snacks.util.lsp.on({ method = 'textDocument/foldingRange' }, function()
        if vim.wo.foldmethod == 'manual' or vim.wo.foldmethod == '' then
          vim.opt_local.foldmethod = 'expr'
          vim.opt_local.foldexpr = 'v:lua.vim.lsp.foldexpr()'
        end
      end)

      local keys = {
        { '<leader>cl', function() Snacks.picker.lsp_config() end, desc = 'LSP Info' },
        { 'gd', function() Snacks.picker.lsp_definitions() end, desc = 'Goto Definition', lsp = { method = 'textDocument/definition' } },
        { 'gr', function() Snacks.picker.lsp_references() end, desc = 'References', lsp = { method = 'textDocument/references' } },
        { 'gI', function() Snacks.picker.lsp_implementations() end, desc = 'Goto Implementation', lsp = { method = 'textDocument/implementation' } },
        { 'gy', function() Snacks.picker.lsp_type_definitions() end, desc = 'Goto Type Definition', lsp = { method = 'textDocument/typeDefinition' } },
        { 'gD', vim.lsp.buf.declaration, desc = 'Goto Declaration', lsp = { method = 'textDocument/declaration' } },
        { 'K', vim.lsp.buf.hover, desc = 'Hover', lsp = { method = 'textDocument/hover' } },
        { 'gK', vim.lsp.buf.signature_help, desc = 'Signature Help', lsp = { method = 'textDocument/signatureHelp' } },
        { '<C-k>', vim.lsp.buf.signature_help, desc = 'Signature Help', mode = 'i', lsp = { method = 'textDocument/signatureHelp' } },
        { '<leader>ca', vim.lsp.buf.code_action, desc = 'Code Action', mode = { 'n', 'x' }, lsp = { method = 'textDocument/codeAction' } },
        { '<leader>cr', vim.lsp.buf.rename, desc = 'Rename', lsp = { method = 'textDocument/rename' } },
      }

      for _, key in ipairs(keys) do
        Snacks.keymap.set(key.mode or 'n', key[1], key[2], {
          desc = key.desc,
          lsp = key.lsp,
          silent = true,
        })
      end
    end,
  },
}
