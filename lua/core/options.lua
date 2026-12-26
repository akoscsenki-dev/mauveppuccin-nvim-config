-- Centers the cursor
-- vim.opt.scrolloff = 999
-- Automatically change working directory based
-- on buffer, might break plugins
vim.opt.autochdir = true
-- Mouse Enabled
vim.opt.mouse = "a"
-- No leading key
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '
-- Tab Settings
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.shiftround = true
vim.o.breakindent = true
-- Cursor Highlighting
vim.opt.cursorline = true
vim.api.nvim_set_hl(0, "CursorLine", { bg = "#2a2540" })

-- Window Splitting Behavior
vim.opt.splitright = true
vim.opt.splitbelow = true
-- Show Logs
vim.opt.showcmd = true

-- Line Numbering
vim.wo.number = true
vim.wo.relativenumber = true

-- Case Insensitive UNLESS /C or capital in search
vim.o.ignorecase = true

-- Set Highlight On Search
vim.o.hlsearch = true

-- Clipboard
vim.opt.clipboard = "unnamedplus"

vim.o.winborder = 'rounded'
-- Prevent Diagnostics from overflowing
-- vim.diagnostic.config({
	-- virtual_text = {
		-- wrap = true,
		-- spacing = 2,
	-- }
-- })
