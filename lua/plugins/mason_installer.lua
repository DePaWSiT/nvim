return {
  "WhoIsSethDaniel/mason-tool-installer.nvim",
  event = { "BufNewFile", "BufReadPre" },
  dependencies = {
    "mason-org/mason.nvim",
    "mason-org/mason-lspconfig.nvim",
  },
  opts = function()
    local options = require("DePaWSiT.options")
    return {
      ensure_installed = {
        {
          "bashls",
          condition = function()
            return options.bash
          end,
        },
        {
          "csharpier",
          condition = function()
            return options.csharp
          end,
        },
        {
          "jdtls",
          condition = function()
            return options.java
          end,
        },
        {
          "lua_ls",
          condition = function()
            return options.lua
          end,
        },
        {
          "stylua",
          condition = function()
            return options.lua
          end,
        },
        "html",
        "cssls",
        "prettier",
        {
          "ts_ls",
          condition = function()
            return options.jtscript
          end,
        },
        {
          "black",
          condition = function()
            return options.python
          end,
        },
        {
          "rust_analyzer",
          condition = function()
            return options.rust
          end,
        },
        {
          "lemminx",
          condition = function()
            return options.xml
          end,
        },
        {
          "xmlformatter",
          condition = function()
            return options.xml
          end,
        },
        {
          "zuban",
          condition = function()
            return options.python
          end,
        },
      },
    }
  end,
}
