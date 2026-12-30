return {
  {
    "JavaHello/spring-boot.nvim",
    enabled = function()
      return require("DePaWSiT.options").java
    end,
    ft = { "java", "yaml", "jproperties" },
    dependencies = {
      "mfussenegger/nvim-jdtls",
    },
    opts = {},
  },
  {
    "DePaWSiT/springboot-nvim",
    enabled = function()
      return require("DePaWSiT.options").java
    end,
    ft = { "java", "yaml", "jproperties" },
    lazy = true,
    branch = "personal",
    dependencies = {
      "neovim/nvim-lspconfig",
      "mfussenegger/nvim-jdtls",
    },
    opts = {
      dev_menu = true,
    },
    cmd = { "Spring" },
    dev = false,
  },
}
