return {
  { "tpope/vim-rails" },

  {
    "nvim-treesitter/nvim-treesitter",
    dependencies = { "RRethy/nvim-treesitter-endwise" },
    opts = {
      endwise = { enable = true },
    },
  },

  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        stimulus_ls = {},
      },
    },
  },

  {
    "mason-org/mason.nvim",
    opts = {
      ensure_installed = {
        "stimulus-language-server",
        "erb-formatter",
      },
    },
  },

  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        eruby = { "erb_format" },
      },
    },
  },
}
