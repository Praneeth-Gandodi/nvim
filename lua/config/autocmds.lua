-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. `vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")`

-- Keep visual selections uniform: turn off CursorLine while selecting text,
-- then put it back when leaving visual mode.
local cursorline_group = vim.api.nvim_create_augroup("UserVisualCursorLine", { clear = true })
local cursorline_restore = false

vim.api.nvim_create_autocmd("ModeChanged", {
  group = cursorline_group,
  pattern = "*:[vV\22]*",
  callback = function()
    if vim.wo.cursorline then
      cursorline_restore = true
      vim.wo.cursorline = false
    end
  end,
})

vim.api.nvim_create_autocmd("ModeChanged", {
  group = cursorline_group,
  pattern = "[vV\22]*:*",
  callback = function()
    if cursorline_restore then
      cursorline_restore = false
      vim.wo.cursorline = true
    end
  end,
})
