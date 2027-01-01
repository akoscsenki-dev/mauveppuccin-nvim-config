return {
  "3rd/image.nvim",
  build = false,
	lazy = false,
  ft = { "markdown" },
  opts = {
    backend = "ueberzug",
    processor = "magick_cli",
    integrations = { markdown = { enabled = true } },
  },
}
