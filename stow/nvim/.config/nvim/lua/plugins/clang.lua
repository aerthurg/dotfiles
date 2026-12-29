return {
  {
    "mason-org/mason.nvim",
    opts = {
      ensure_installed = { "clangd", "clang-format", "clang-tidy" },
    },
  },
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        c = { "clang-format" },
        cpp = { "clang-format" },
      },
    },
  },
}
