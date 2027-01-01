return {
  "nvim-mini/mini.files",
  version = "*",
  lazy = false, -- so `nvim .` opens in mini.files
  dependencies = { "nvim-tree/nvim-web-devicons" },
  config = function()
  require("mini.files").setup({
    windows = { preview = true, width_preview = 40 },
  })

  local mauve, dark, text = "#cba6f7", "#1e1e2e", "#cdd6f4"

  local function colors()
    local set = vim.api.nvim_set_hl
    set(0, "MiniFilesNormal",         { fg = text, bg = "NONE" })
    set(0, "MiniFilesBorder",         { fg = mauve, bg = "NONE" })
    set(0, "MiniFilesBorderModified", { fg = "#f9e2af", bg = "NONE" })
    set(0, "MiniFilesTitle",          { fg = "#6c7086", bg = "NONE" })
    set(0, "MiniFilesTitleFocused",   { fg = dark, bg = mauve, bold = true })
    set(0, "MiniFilesCursorLine",     { bg = "#313244", bold = true })
    set(0, "MiniFilesDirectory",      { fg = mauve, bold = true })
    set(0, "MiniFilesFile",           { fg = text })
  end

  colors()
  vim.api.nvim_create_autocmd("ColorScheme", { callback = colors })
end,
  keys = {
    {
      "<leader>e",
      function()
        local files = require("mini.files")
        if not files.close() then
          local path = vim.api.nvim_buf_get_name(0)
          files.open(vim.uv.fs_stat(path) and path or nil)
        end
      end,
      desc = "File explorer",
    },
  },
}
