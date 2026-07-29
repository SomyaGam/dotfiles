---@class lib.treesitter
local M = {}

M._installed = nil ---@type table<string, boolean>?
M._queries = {} ---@type table<string, boolean>

---@param update boolean?
function M.get_installed(update)
  if update then
    M._installed, M._queries = {}, {}
    for _, lang in ipairs(require('nvim-treesitter').get_installed('parsers')) do
      M._installed[lang] = true
    end
  end
  return M._installed or {}
end

---@param lang string
---@param query string
function M.have_query(lang, query)
  local key = lang .. ':' .. query
  if M._queries[key] == nil then
    M._queries[key] = vim.treesitter.query.get(lang, query) ~= nil
  end
  return M._queries[key]
end

---@param what string|number|nil
---@param query? string
---@return boolean
function M.have(what, query)
  what = what or vim.api.nvim_get_current_buf()
  what = type(what) == 'number' and vim.bo[what].filetype or what --[[@as string]]
  local lang = vim.treesitter.language.get_lang(what)
  if lang == nil or M.get_installed()[lang] == nil then
    return false
  end
  if query and not M.have_query(lang, query) then
    return false
  end
  return true
end

function M.foldexpr()
  return M.have(nil, 'folds') and vim.treesitter.foldexpr() or '0'
end

function M.indentexpr()
  return M.have(nil, 'indents') and require('nvim-treesitter').indentexpr() or -1
end

---@return boolean ok, table<string, boolean> health
function M.check()
  ---@param tool string
  local function have(tool)
    return vim.fn.executable(tool) == 1
  end

  local have_cc = vim.env.CC ~= nil
    or have('cc')
    or have('gcc')
    or have('clang')

  ---@type table<string, boolean>
  local health = {
    ['tree-sitter (CLI)'] = have('tree-sitter'),
    ['C compiler'] = have_cc,
    tar = have('tar'),
    curl = have('curl'),
  }

  local ok = true
  for _, v in pairs(health) do
    ok = ok and v
  end
  return ok, health
end

return M
