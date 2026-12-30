return {
  "windwp/nvim-ts-autotag",
  ft = { "html", "javascript", "typescript", "xaml", "markdown", "xml" },
  opts = {
    opts = {
      enable_close = true,
      enable_rename = true,
      enable_close_on_slash = false,
    },
    per_filetype = {},
    aliases = {
      ["xaml"] = "xml",
    },
  },
}
