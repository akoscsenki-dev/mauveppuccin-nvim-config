return {
  "nvim-telescope/telescope.nvim",
  dependencies = {
    "nvim-lua/plenary.nvim",
    { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
  },
  cmd = "Telescope",
  keys = {
    { "<Space><Space>", function() require("telescope.builtin").find_files() end, desc = "Find files" },
    { "<Space>g", function() require("telescope.builtin").live_grep() end, desc = "Live grep" },
  },
  config = function()
    local telescope = require("telescope")

    telescope.setup({
      extensions = {
        fzf = {
          fuzzy = true,
          override_generic_sorter = true,
          override_file_sorter = true,
          case_mode = "ignore_case",
        },
      },
    })
    telescope.load_extension("fzf")

    vim.api.nvim_set_hl(0, "TelescopeBorder", { fg = "#cba6f7" })
    vim.api.nvim_set_hl(0, "TelescopeMatching", { fg = "#9572bf" })
    vim.api.nvim_set_hl(0, "TelescopeNormal", { fg = "#cba6f7" })
		vim.api.nvim_set_hl(0, "TelescopeSelection", { bg = "#3f3f5f" })
  end,
}
