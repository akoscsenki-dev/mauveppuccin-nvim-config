return {
  "3rd/image.nvim",
  build = false,
  lazy = false,
  config = function()
    local image = require("image")

    image.setup({
      backend = "ueberzug",
      processor = "magick_cli",
      integrations = { markdown = { enabled = true } },
      hijack_file_patterns = {}, -- handled below
    })

    vim.api.nvim_create_autocmd("BufWinEnter", {
      group = vim.api.nvim_create_augroup("UserImages", {}),
      pattern = { "*.png", "*.jpg", "*.jpeg", "*.gif", "*.webp" },
      callback = function(ev)
        if vim.bo[ev.buf].buftype ~= "" or not vim.uv.fs_stat(ev.match) then return end
        image.hijack_buffer(ev.match, vim.api.nvim_get_current_win(), ev.buf)
      end,
    })
  end,
}
