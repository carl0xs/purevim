-- Colorscheme selection and options for PureVim's own theme.
-- Configured via `colorscheme` in `vim.g.purevim_features`:
--   colorscheme = false                 -> keep Neovim's default
--   colorscheme = "habamax"             -> any Neovim theme
--   colorscheme = { name = "habamax" }  -> same, long form
--   colorscheme = { transparent = true, colors = { yellow = "#f0f" } }
local M = {}

local defaults = {
  name = "purevim",
  transparent = false,
  colors = {},          -- override any key of the palette in colors/purevim.lua
  italics = {
    comments  = true,
    keywords  = false,
    functions = false,
    strings   = false,
    variables = false,
  },
}

local options = defaults

function M.options()
  return options
end

function M.setup(opts)
  if type(opts) == "string" then
    opts = { name = opts }
  elseif type(opts) ~= "table" then
    opts = {}
  end

  options = vim.tbl_deep_extend("force", defaults, opts)

  local ok, err = pcall(vim.cmd.colorscheme, options.name)
  if not ok then
    vim.notify(
      "[PureVim] colorscheme '" .. options.name .. "' unavailable: " .. tostring(err),
      vim.log.levels.WARN
    )
  end
end

return M
