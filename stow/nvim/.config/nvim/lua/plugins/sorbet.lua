return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        sorbet = {
          cmd = { "bundle", "exec", "srb", "tc", "--lsp" },
          root_dir = function(fname)
            return require("lspconfig.util").root_pattern("sorbet/config")(fname)
          end,
        },
      },
    },
  },
}
