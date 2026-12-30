return {
  "mfussenegger/nvim-jdtls",
  enabled = function()
    return require("DePaWSiT.options").java
  end,
  event = { "BufRead", "BufNewFile" },
  config = false,
  dependencies = {
    --"DePaWSiT/nvim-dap",
    "mfussenegger/nvim-dap",
  },
}
