-- Switch colorscheme at runtime without touching the background.
-- (The old `bg = "none"` transparency hack was removed so the theme keeps
-- its solid dark background, like Primeagen's setup.)
function ColorMyNeovim(color)
  vim.cmd.colorscheme(color or "rose-pine")
end

--ColorMyNeovim("default")
