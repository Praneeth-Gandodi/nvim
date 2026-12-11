return {
  "danymat/neogen",
  ft = "python",
  dependencies = "nvim-treesitter/nvim-treesitter",
  config = function()
    require("neogen").setup({
      enabled = true,
      languages = {
        python = {
          template = {
            annotation_convention = "google_docstrings", -- or "numpydoc", "reST"
          },
        },
      },
    })
  end,
}
