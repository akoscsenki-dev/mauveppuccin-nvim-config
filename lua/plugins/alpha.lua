return {
  "goolord/alpha-nvim",
  event = "VimEnter",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  config = function()
    local headers = require("config.headers")
    local theta = require("alpha.themes.theta")
    local dashboard = require("alpha.themes.dashboard")

    theta.buttons.val = {
      { type = "text", val = "Quick links", opts = { hl = "SpecialComment", position = "center" } },
      { type = "padding", val = 1 },
      dashboard.button("e", "\u{f15b}  New file", "<cmd>ene<CR>"),
      dashboard.button("SPC SPC", "\u{f002}  Find file", "<cmd>Telescope find_files<CR>"),
      dashboard.button("g", "\u{f0b0}  Live grep", "<cmd>Telescope live_grep<CR>"),
      dashboard.button("c", "\u{f013}  Config", "<cmd>cd ~/.config/nvim<CR>"),
      dashboard.button("u", "\u{f021}  Update plugins", "<cmd>Lazy sync<CR>"),
      dashboard.button("q", "\u{f011}  Quit", "<cmd>qa<CR>"),
    }

    vim.api.nvim_set_hl(0, "AlphaHeaderColor", { fg = "#cba6f7", bold = true })
    theta.header.val = headers.ogre
    theta.header.opts.hl = "AlphaHeaderColor"

    require("alpha").setup(theta.config)
  end,
}
