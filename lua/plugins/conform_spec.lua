return {
  "stevearc/conform.nvim",
  enabled = true,
  event = { "BufWritePre" },
  dependencies = { "folke/snacks.nvim" },
  cmd = { "ConformInfo" },
  keys = function()
    local remap = require("DePaWSiT.remap")
    return {
      {
        remap.FORMAT_FILE,
        function()
          local formatters = require("format-toggle").available_formatters()
          require("conform").format(
            { formatters = formatters.formatters, lsp_format = formatters.lsp_format, async = true },
            function(err, did_edit)
              if err then
                vim.notify("Failed to format: " .. err, vim.log.levels.ERROR, { title = "Conform" })
              elseif did_edit then
                vim.notify("No changes made upon formatting", vim.log.levels.INFO, { title = "Conform" })
              end
            end
          )
          vim.cmd("write")
        end,
        mode = "n",
        desc = "Format buffer",
      },
    }
  end,
  opts = function()
    return {
      formatters_by_ft = {
        cs = { "csharpier" },
        xml = { "xmlformatter" }, -- Works for both .xml and .xaml files
        html = { "prettier" },
        css = { "prettier" },
        javascript = { "prettier" },
        javascriptreact = { "prettier" },
        typescript = { "prettier" },
        typescriptreact = { "prettier" },
        json = { "prettier" },
        scss = { "prettier" },
        markdown = { "prettier" },
        lua = { "stylua" },
      },
      formatters = {
        xmlformatter = {
          command = "xmlformat",
          args = { "--blanks", "--indent", 2, "--indent-char", " ", "-" },
          stdin = true,
        },
        csharpier = {
          command = "csharpier",
          args = { "format", "--stdin-path", "$FILENAME", "--write-stdout" },
          stdin = true,
        },
        prettier = {
          command = "prettier",
          args = { "--write", "--log-level", "silent", "--stdin-filepath", "$FILENAME" },
          stdin = true,
        },
      },
    }
  end,
  config = function(_, opts)
    opts.format_on_save = function(bufnr)
      local formatters = require("format-toggle").available_formatters(bufnr)
      return {
        formatters = formatters.formatters,
        lsp_format = formatters.lsp_format,
        timeout = 1000,
      }
    end

    require("conform").setup(opts)
    vim.filetype.add({
      extension = {
        xaml = "xml",
      },
    })
  end,
}
