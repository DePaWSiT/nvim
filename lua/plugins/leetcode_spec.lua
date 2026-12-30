return {
  "kawre/leetcode.nvim",
  enabled = function()
    return require("DePaWSiT.options").leetcode
  end,
  build = ":TSUpdate html",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "MunifTanjim/nui.nvim",
  },
  opts = {
    lang = "csharp",
  },
}
