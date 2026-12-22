local ts = require('lib.treesitter')

return {
  {
    'nvim-treesitter/nvim-treesitter',
    lazy = false,
    build = ':TSUpdate',
    cmd = { 'TSUpdate', 'TSInstall', 'TSLog', 'TSUninstall' },
    opts = {
      ensure_installed = {
        'bash',
        'c',
        'css',
        'diff',
        'hcl',
        'html',
        'javascript',
        'jsdoc',
        'json',
        'lua',
        'luadoc',
        'markdown',
        'markdown_inline',
        'python',
        'query',
        'regex',
        'rust',
        'terraform',
        'toml',
        'tsx',
        'typescript',
        'vim',
        'vimdoc',
        'yaml',
      },
      highlight = { enable = true },
      indent = { enable = true },
      folds = { enable = true },
    },
    config = function(_, opts)
      local TS = require('nvim-treesitter')
      TS.setup({})
      ts.get_installed(true)

      local to_install = vim.tbl_filter(function(lang)
        return not ts.have(lang)
      end, opts.ensure_installed or {})
      if #to_install > 0 then
        TS.install(to_install)
      end

      -- Neovim's default ft for *.tfvars is terraform-vars; the terraform
      -- parser highlights it once registered. *.tfvars.example would otherwise
      -- be ft=conf (last suffix .example).
      vim.treesitter.language.register('terraform', 'terraform-vars')
      vim.filetype.add({
        pattern = {
          ['.*%.tfvars%.example'] = 'terraform-vars',
        },
      })

      vim.api.nvim_create_autocmd('FileType', {
        group = vim.api.nvim_create_augroup('nvim-treesitter-features', { clear = true }),
        callback = function(ev)
          local ft, lang = ev.match, vim.treesitter.language.get_lang(ev.match)
          if not ts.have(ft) then
            return
          end

          local function enabled(feat, query)
            local f = opts[feat] or {}
            return f.enable ~= false
              and not (type(f.disable) == 'table' and vim.tbl_contains(f.disable, lang))
              and ts.have(ft, query)
          end

          if enabled('highlight', 'highlights') then
            pcall(vim.treesitter.start, ev.buf)
          end

          if enabled('indent', 'indents') then
            vim.bo[ev.buf].indentexpr = "v:lua.require('lib.treesitter').indentexpr()"
          end

          if enabled('folds', 'folds') then
            vim.wo.foldmethod = 'expr'
            vim.wo.foldexpr = "v:lua.require('lib.treesitter').foldexpr()"
          end
        end,
      })
    end,
  },
}
