return {
  {
    "nvim-treesitter/nvim-treesitter",
    opts = { ensure_installed = { "embedded_template", "css" } },
  },
  {
    "mason-org/mason.nvim",
    opts = {
      ensure_installed = {
        "ruby-lsp",
        "rubocop",
        "sorbet",
        "herb-language-server",
      },
    },
  },
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        sorbet = {
          root_markers = { "sorbet/config" },
          filetypes = { "ruby" },
        },
        ruby_lsp = {
          -- Use Sorbet instead of ruby-lsp in projects that have Sorbet configured.
          root_dir = function(bufnr, on_dir)
            local root = vim.fs.root(bufnr, { "Gemfile", ".git" })
            if root and vim.fn.filereadable(root .. "/sorbet/config") == 0 then
              on_dir(root)
            end
          end,
        },
        herb_ls = {
          root_markers = { "Gemfile", ".git" },
        },
      },
    },
  },
  {
    "tpope/vim-rails",
    ft = { "ruby", "eruby" },
  },
}
