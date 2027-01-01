return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  lazy = false, -- lazy-loading isn't supported
  build = ":TSUpdate",
  config = function()
    local ts = require("nvim-treesitter")

    ts.install({ "c", "lua", "rust", "vim", "html", "cpp", "c_sharp",
      "python", "bash", "javascript", "dart" })

    vim.api.nvim_create_autocmd("FileType", {
      group = vim.api.nvim_create_augroup("UserTreesitter", {}),
      callback = function(ev)
        local lang = vim.treesitter.language.get_lang(ev.match)
        if not vim.tbl_contains(ts.get_available(), lang) then return end

        ts.install(lang):await(vim.schedule_wrap(function() -- auto_install
          if not vim.api.nvim_buf_is_valid(ev.buf) then return end
          if pcall(vim.treesitter.start, ev.buf, lang) then
            vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
          end
        end))
      end,
    })
		vim.api.nvim_set_hl(0, "Normal", { bg = "NONE" })
vim.api.nvim_set_hl(0, "NormalFloat", { bg = "NONE" })
vim.api.nvim_set_hl(0, "FloatBorder", {
    fg = "#cba6f7",
    bg = "NONE",
})
  end,
}
