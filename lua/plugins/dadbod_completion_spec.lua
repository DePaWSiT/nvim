return {
  "kristijanhusak/vim-dadbod-completion",
  enabled = function()
    return require("DePaWSiT.options").sql
  end,
  ft = { "sql", "mysql", "plsql" },
}
