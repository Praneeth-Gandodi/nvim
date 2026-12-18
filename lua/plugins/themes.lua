return {
  {
    "rose-pine/neovim",
    name = "rose-pine",
    lazy = true,
    opts = {
      variant = "moon", -- darkest variant, same as Primeagen's `rose-pine-moon`
      dark_variant = "moon",
      styles = {
        transparency = false, -- solid background, no see-through
      },
      -- Black background (Primeagen-style): keep Rose Pine's syntax colors,
      -- but make the editor background pure black instead of #232136.
      palette = {
        moon = {
          base = "#000000", -- main editor background
          _nc = "#000000", -- inactive windows
          surface = "#000000", -- floats, panels, statusline, explorer sidebar
          overlay = "#1c1c1c", -- cursorline, selections
          highlight_low = "#141414",
          highlight_med = "#2a2a2a",
          highlight_high = "#3a3a3a",
        },
      },
      -- Make visual selection clearly visible on pure black (default is a
      -- faint 15% iris tint: #1d1923).
      highlight_groups = {
        Visual = { bg = "#56526e", blend = 100 },
      },
    },
  },
  -- { "rebelot/kanagawa.nvim", lazy = true },
  {
    "Mofiqul/vscode.nvim",
    lazy = true,
    opts = { style = "dark" },
  },
  -- { "EdenEast/nightfox.nvim", lazy = true },
  -- { "navarasu/onedark.nvim", lazy = true },
  -- { "Mofiqul/dracula.nvim", lazy = true },
  -- { "neanias/everforest-nvim", lazy = true },
  -- { "ellisonleao/gruvbox.nvim", lazy = true },
  -- { "AlexvZyl/nordic.nvim", lazy = true },
  -- { "projekt0n/github-nvim-theme", lazy = true },
  { "catppuccin/nvim", name = "catppuccin", priority = 1000, opts = {
    flavour = "mocha",
  } },
}
