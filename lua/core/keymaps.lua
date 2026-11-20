local map = vim.keymap.set
local opts = { silent = true }

map('n', '<c-f>', ':NvimTreeFindFileToggle<CR>')
map({ "n", "v", "o" }, "é", "$", opts)
map('n', '<Tab>', '<C-w>', opts)
map('n', '<ScrollWheelUp>', '5<C-y>', opts)
map('n', '<ScrollWheelDown>', '5<C-e>', opts)
-- vim.keymap.set('i', '<Esc>', { noremap = true, silent = true })
map('n', 'tt', ':belowright split | terminal<CR>', opts)
map('n', '<c-t>', ':belowright split | terminal<CR>', opts)
-- Auto‑write on every text change (insert or normal mode)
vim.api.nvim_create_autocmd({ "TextChanged", "TextChangedI" }, {
  pattern = "*",                                  -- all buffers
  callback = function() vim.cmd("silent! write") end,   -- write silently
  desc = "Write file automatically when you modify it",
})
map('n', 'Q', 'q', opts)
map('n', '<A-Left>', ':vertical resize -5<CR>', opts)
map('n', '<A-Right>', ':vertical resize +5<CR>', opts)
map("n", "<A-Up>",   ":resize +5<CR>", opts)
map("n", "<A-Down>", ":resize -5<CR>", opts)
map('t', '<Esc>', [[<C-\><C-n>]])
map('n', 'l', ':CodeCompanionChat<CR>', opts)
map("n", "o", "ox<BS>", opts)
map("n", "O", "Ox<BS>", opts)
-- Careful w/ this, might break nvim-cmp
map("i", "<CR>", "<CR>x<BS>", opts)
-- Buffer Keymaps
map("n", "<A-,>", "<Cmd>BufferPrevious<CR>", opts)
map("n", "<A-.>", "<Cmd>BufferNext<CR>", opts)

map("n", "<Space>n", function()
  local dir = vim.fn.expand("%:p:h")
  if dir == "" then dir = vim.fn.getcwd() end

  vim.ui.input({ prompt = "New file: ", default = dir .. "/" }, function(path)
    if path and path ~= "" then
      vim.fn.mkdir(vim.fn.fnamemodify(path, ":h"), "p")
      vim.cmd.edit(vim.fn.fnameescape(path))
    end
  end)
end, { desc = "New file in current dir" })
