return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  enabled = true,
  -- event = { "BufNewFile", "BufReadPre" },
  build = ":TSUpdate",
  config = function()
    local op = require("DePaWSiT.options")
    local tbl = {
      -- A
      -- B
      -- C
      "c",
      "css",
      -- D
      -- E
      -- F
      -- G
      -- H
      "html",
      -- I
      -- J
      -- K
      -- L
      -- M
      "markdown",
      "markdown_inline",
      -- N
      -- O
      -- P
      -- Q
      "query",
      -- R
      "regex",
      -- S
      -- T
      "toml",
      -- U
      -- V
      "vim",
      "vimdoc",
      -- W
      -- X
      -- Y
      "yaml",
      -- Z
    }

    if op.bash then
      table.insert(tbl, "bash")
    end

    if op.csharp then
      table.insert(tbl, "c_sharp")
    end

    if op.java then
      table.insert(tbl, "java")
      table.insert(tbl, "javadoc")
    end

    if op.lua then
      table.insert(tbl, "lua")
    end

    if op.python then
      table.insert(tbl, "python")
    end

    if op.rust then
      table.insert(tbl, "rust")
    end

    require("nvim-treesitter").install(tbl)
  end,
}
