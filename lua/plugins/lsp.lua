return {
  {
    "mason-org/mason.nvim",
    opts = {
      ensure_installed = {
        "stylua",
        "shfmt",
        "prettier",
        "emmet-language-server",
        "html-lsp",
        "css-lsp",
        "clangd",
        "pyright",
        "vtsls",
        "ruff",
        "jdtls",
      },
    },
  },
  {
    "mfussenegger/nvim-jdtls",
    ft = "java",
    config = function()
      local jdtls = require("jdtls")
      local root_dir = jdtls.setup.find_root({ ".git", "mvnw", "gradlew", "pom.xml", "build.gradle" })
        or vim.fn.expand("%:p:h")

      local config = {
        cmd = { "jdtls" },
        root_dir = root_dir,
        settings = { java = {} },
        init_options = { bundles = {} },
      }
      jdtls.start_or_attach(config)
    end,
  },
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        emmet_language_server = {},
        cssls = {},
        clangd = {},
        pyright = {},
        vtsls = {},
        ruff = {},
        jdtls = {},
      },
    },
  },
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        javascript = { "prettier" },
        typescript = { "prettier" },
        javascriptreact = { "prettier" },
        typescriptreact = { "prettier" },
        json = { "prettier" },
      },
    },
  },
}
