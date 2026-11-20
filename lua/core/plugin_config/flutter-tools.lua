require("flutter-tools").setup {
	lsp = {
		capabilities = require('lsp_config').default_capabilities(),
	}
}
