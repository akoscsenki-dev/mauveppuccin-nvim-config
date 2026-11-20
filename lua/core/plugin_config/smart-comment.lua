vim.api.nvim_create_autocmd({ "BufEnter", "FileType" }, {
  callback = function()
    if vim.bo.buftype == "" and vim.bo.commentstring == "" then
      vim.bo.commentstring = "# %s"
    end
  end,
})

-- require('Comment').setup()
--
-- local ft = require('Comment.ft')
--
-- ft.set('dart', { '///%s', '/*%s*/' })
-- ft.set('sh', '#%s')
-- ft.set('zsh', '#%s')

-- Dart doc-style comments
vim.api.nvim_create_autocmd("FileType", {
  pattern = "dart",
  callback = function() vim.bo.commentstring = "/// %s" end,
})
-- Shell file comments
vim.api.nvim_create_autocmd("FileType", {
  pattern = { "sh", "zsh", "bash" },
  callback = function() vim.bo.commentstring = "# %s" end,
})
