require("mason").setup({ ui = { border = "rounded" } })
require("mason-lspconfig").setup({
    ensure_installed = { "lua_ls", "csharp_ls", "bashls", "rust_analyzer", "html", "pylsp", "cssls", "ts_ls", "clangd", "emmet_ls" }
})

local capabilities = require("cmp_nvim_lsp").default_capabilities()

-- shared defaults for every mason-managed server
vim.lsp.config('*', {
    capabilities = capabilities,
})

vim.lsp.config['emmet_ls'] = { filetypes = { "html", "css" } }

-- explicitly enable them (don't rely on mason-lspconfig auto-enabling)
vim.lsp.enable({
    "lua_ls", "csharp_ls", "bashls", "rust_analyzer", "html", "pylsp", "cssls", "ts_ls", "clangd", "emmet_ls",
})

-- fires for ANY client that attaches — mason-managed servers AND dartls via flutter-tools
vim.api.nvim_create_autocmd('LspAttach', {
    group = vim.api.nvim_create_augroup('UserLspConfig', {}),
    callback = function(ev)
        local opts = { buffer = ev.buf, noremap = true, silent = true }

        vim.keymap.set('n', 'ct', vim.lsp.buf.code_action, opts)
        vim.keymap.set('n', 'rn', vim.lsp.buf.rename, opts)
        vim.keymap.set('n', 'def', vim.lsp.buf.definition, opts)
        vim.keymap.set('n', 'mpl', vim.lsp.buf.implementation, opts)
        vim.keymap.set('n', 'ref', require('telescope.builtin').lsp_references, opts)
        vim.keymap.set('n', 'f', vim.lsp.buf.hover, opts)
        vim.keymap.set('n', 'rr', vim.diagnostic.open_float, opts)
    end,
})

vim.diagnostic.config({
    virtual_text = true,
    float = {
        border = "rounded",
        source = "always",
        focusable = false,
    },
})
