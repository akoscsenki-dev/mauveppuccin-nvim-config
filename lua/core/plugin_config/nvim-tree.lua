vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

local function my_on_attach(bufnr)
  local api = require("nvim-tree.api")

  local function opts(desc)
    return { desc = "nvim-tree: " .. desc, buffer = bufnr, noremap = true, silent = true, nowait = true }
  end

  api.config.mappings.default_on_attach(bufnr)
  pcall(vim.keymap.del, "n", "<Tab>", { buffer = bufnr })
  vim.keymap.set("n", "p", api.tree.change_root_to_node, opts("Set as Root"))

-- local function click()
--       local mouse = vim.fn.getmousepos()
--
--       -- Make sure the click is inside this NvimTree window
--       if mouse.winid ~= vim.fn.bufwinid(bufnr) then
--         return
--       end
--
--       -- Move cursor to clicked position
--       vim.api.nvim_win_set_cursor(mouse.winid, {
--         mouse.line,
--         mouse.column,
--       })
--
--       local node = api.tree.get_node_under_cursor()
--
--       -- Nothing useful was clicked
--       if not node then
--         return
--       end
--
--       -- Open file or toggle directory
--       api.node.open.edit()
--     end

	-- vim.keymap.set("n", "<LeftMouse>", click, {
	-- 	noremap = true,
	-- 	buffer = bufnr,
	-- 	silent = true,
	-- })
	--
	-- vim.keymap.set("n", "q", function()
 --  		if #vim.api.nvim_list_wins() == 1 then
 --    		vim.cmd("qa")
 --  		else
 --    		require("nvim-tree.api").tree.close()
 --  		end
	-- end, opts("Close"))
	--
end

require("nvim-tree").setup({
	view = {relativenumber = true},
	on_attach = my_on_attach,
})

-- local api = require("nvim-tree.api")

vim.api.nvim_set_hl(0, "NvimTreeFolderName", { fg = "#cba6f7" })
vim.api.nvim_set_hl(0, "NvimTreeEmptyFolderName", { fg = "#cba6f7" })
vim.api.nvim_set_hl(0, "NvimTreeRootFolder", { fg = "#cba6f7" })
vim.api.nvim_set_hl(0, "NvimTreeOpenedFolderName", { fg = "#cba6f7" })
vim.api.nvim_set_hl(0, "NvimTreeExecFile", { fg = "#eba0ac" })
-- vim.keymap.set("n", "<LeftMouse>", function ()
-- 	api.node.open.edit()
-- end)
