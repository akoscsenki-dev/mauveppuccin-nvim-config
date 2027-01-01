return {
  "numToStr/Comment.nvim",
  lazy = false,
  config = function()
    require("Comment").setup()

    local ft = require("Comment.ft")
    ft.set("dart", { "///%s", "/*%s*/" })
    ft.set("sh", "#%s")
    ft.set("zsh", "#%s")
  end,
}
