local builtin = require('telescope.builtin')

vim.keymap.set('n', '<Space><Space>', builtin.find_files)
vim.keymap.set('n', '<Space>g', builtin.live_grep)
-- vim.keymap.set('n', '<Space>s', builtin.oldfiles)
-- vim.keymap.set('n', '<Space>fh', builtin.help_tags)

vim.api.nvim_set_hl(0, "TelescopeBorder", { fg = "#cba6f7" })
vim.api.nvim_set_hl(0, "TelescopeMatching", { fg = "#9572bf" })
vim.api.nvim_set_hl(0, "TelescopeNormal", { fg = "#cba6f7" })

require('telescope').setup({
	extensions = {
		fzf = {
			fuzzy = true,
			override_generic_sorter = true,
			override_file_sorter = true,
			case_mode = "ignore_case",
		},
	},
})

require("telescope").load_extension('fzf')
