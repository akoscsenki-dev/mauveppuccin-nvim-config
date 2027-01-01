return {
  "neovim/nvim-lspconfig",
  dependencies = {
    { "mason-org/mason.nvim", opts = { ui = { border = "rounded" } } },
    "mason-org/mason-lspconfig.nvim",
    "saghen/blink.cmp",
  },
  config = function()
    local servers = {
      "lua_ls", "csharp_ls", "bashls", "rust_analyzer", "html",
      "pylsp", "cssls", "ts_ls", "clangd", "emmet_ls",
    }

    require("mason-lspconfig").setup({
      ensure_installed = servers,
      automatic_enable = false,
    })

    vim.lsp.config("emmet_ls", { filetypes = { "html", "css" } })
    vim.lsp.enable(servers)

    vim.api.nvim_create_autocmd("LspAttach", {
      group = vim.api.nvim_create_augroup("UserLspConfig", {}),
      callback = function(ev)
        local function map(lhs, rhs, desc)
          vim.keymap.set("n", lhs, rhs, { buffer = ev.buf, silent = true, desc = desc })
        end

        map("rr", vim.diagnostic.open_float, "Show error")
        map("f", vim.lsp.buf.hover, "Hover info")
        map("ct", vim.lsp.buf.code_action, "Code action")
        map("rn", vim.lsp.buf.rename, "Rename")
        map("def", vim.lsp.buf.definition, "Definition")
        map("mpl", vim.lsp.buf.implementation, "Implementation")
        map("ref", function()
          require("telescope.builtin").lsp_references()
        end, "References")
      end,
    })

    vim.diagnostic.config({
      virtual_text = true,
      float = { border = "rounded", source = true, focusable = false },
    })
  end,
}
