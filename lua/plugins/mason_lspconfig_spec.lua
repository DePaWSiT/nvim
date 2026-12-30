return {
  "mason-org/mason-lspconfig.nvim",
  event = { "BufNewFile", "BufReadPre" },
  dependencies = {
    { "mason-org/mason.nvim", opts = {} },
    "neovim/nvim-lspconfig",
  },
  opts = {
    automatic_enable = {
      exclude = { "jdtls", "rust_analyzer", "roslyn_ls" },
    }, --config is done in lsp_config_spec.lua
  },
  config = function(_, opts)
    require("mason-lspconfig").setup(opts)
  end,
}
