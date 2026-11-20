require("barbar").setup {
	auto_hide = 1,
	sidebar_filetypes = {
		NvimTree= true,
	},
	maximum_padding = 1,
	minimum_padding = 1,
}


local function find_or_quit()
  local actions = require("telescope.actions")
  require("telescope.builtin").find_files({
    attach_mappings = function(prompt_bufnr, map)
      local function quit()
        actions.close(prompt_bufnr)
        vim.cmd("qa")
      end
      map("i", "<Esc>", quit)
      map("n", "<Esc>", quit)
      map("i", "<C-c>", quit)
      map("n", "<C-c>", quit)
      return true
    end,
  })
end


vim.keymap.set("n", "q", function()
  local buffers = vim.fn.getbufinfo({ buflisted = 1 })

	if #buffers > 1 then
    vim.cmd("BufferClose")
	else
		vim.cmd("BufferClose")
		vim.schedule(find_or_quit)
  end
end, { silent = true })
