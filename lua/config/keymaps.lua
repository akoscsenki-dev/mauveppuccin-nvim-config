local map = vim.keymap.set
local opts = { silent = true }

map({ "n", "v", "o" }, "é", "$", opts)
map("n", "<Tab>", "<C-w>", opts)
map("n", "<ScrollWheelUp>", "5<C-y>", opts)
map("n", "<ScrollWheelDown>", "5<C-e>", opts)
map("n", "tt", ":belowright split | terminal<CR>", opts)
map("n", "<C-t>", ":belowright split | terminal<CR>", opts)
map("n", "Q", "q", opts)
map("n", "<A-Left>", ":vertical resize -5<CR>", opts)
map("n", "<A-Right>", ":vertical resize +5<CR>", opts)
map("n", "<A-Up>", ":resize +5<CR>", opts)
map("n", "<A-Down>", ":resize -5<CR>", opts)
map("t", "<Esc>", [[<C-\><C-n>]])
map("n", "l", ":CodeCompanionChat<CR>", opts)
map("n", "o", "ox<BS>", opts)
map("n", "O", "Ox<BS>", opts)
map("i", "<CR>", "<CR>x<BS>", opts)

-- bufferline
map("n", "<A-,>", "<Cmd>:bprevious<CR>", opts)
map("n", "<A-.>", "<Cmd>:bnext<CR>", opts)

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

-- autosave, normal file buffers only
vim.api.nvim_create_autocmd({ "TextChanged", "TextChangedI" }, {
  callback = function()
    if vim.bo.buftype == "" then vim.cmd("silent! write") end
  end,
})

local function find_or_quit()
  local actions = require("telescope.actions")
  require("telescope.builtin").find_files({
    attach_mappings = function(prompt_bufnr, map)
      local function quit()
        actions.close(prompt_bufnr)
        vim.cmd("qa")
      end
      map({ "i", "n" }, "<Esc>", quit)
      map({ "i", "n" }, "<C-c>", quit)
      return true
    end,
  })
end

-- closes the buffer without breaking the window layout
local function close_buffer()
  local cur = vim.api.nvim_get_current_buf()
  if vim.bo[cur].modified then
    vim.notify("Buffer has unsaved changes", vim.log.levels.WARN)
    return
  end

  local others = vim.tbl_filter(function(b)
    return b.bufnr ~= cur
  end, vim.fn.getbufinfo({ buflisted = 1 }))

  local last = others[#others]
  local target = last and last.bufnr or vim.api.nvim_create_buf(true, false)

  for _, win in ipairs(vim.fn.win_findbuf(cur)) do
    vim.api.nvim_win_set_buf(win, target)
  end
  if vim.api.nvim_buf_is_valid(cur) then
    vim.api.nvim_buf_delete(cur, { force = vim.bo[cur].buftype == "terminal" })
  end
	
  if not last then
    -- vim.schedule(find_or_quit)
		vim.cmd("q")
  end
end

vim.keymap.set("n", "q", close_buffer, { silent = true })
