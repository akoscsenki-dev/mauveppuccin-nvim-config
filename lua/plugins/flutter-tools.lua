return {
  "nvim-flutter/flutter-tools.nvim",
  ft = "dart",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "saghen/blink.cmp",
  },
  config = function()
    require("flutter-tools").setup({
      lsp = {
        capabilities = require("blink.cmp").get_lsp_capabilities(),
      },
    })
  end,
}
