return {
  "nvim-lualine/lualine.nvim",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  config = function()
    local mauve, red    = "#cba6f7", "#f38ba8"
    local green, peach  = "#a6e3a1", "#fab387"
    local base, surface = "#1e1e2e", "#313244"
    local text, overlay = "#cdd6f4", "#6c7086"

    local function mode(accent)
      return {
        a = { fg = base, bg = accent, gui = "bold" },
        b = { fg = accent, bg = surface },
        c = { fg = text, bg = "NONE" }, -- transparent middle
      }
    end

    local inactive = { fg = overlay, bg = "NONE" }

    require("lualine").setup({
      options = {
        icons_enabled = true,
        theme = {
          normal   = mode(mauve),
          insert   = mode(red),
          command  = mode(mauve),
          visual   = mode(peach),
          replace  = mode(green),
          inactive = { a = inactive, b = inactive, c = inactive },
        },
      },
      sections = {
        lualine_a = { "filename" },
        lualine_b = { "filetype" },
        lualine_c = { "diagnostics" },
        lualine_x = { "branch" },
      },
    })
  end,
}
