return {
  "folke/lazydev.nvim",
  enabled = function()
    return require("DePaWSiT.options").lua
  end,
  ft = "lua",
  opts = {
    library = {
      { path = "${3rd}/luv/library", words = { "vim%.uv" } },
    },
  },
}
