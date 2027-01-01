local signs = {
  add          = { text = "+" },
  change       = { text = "~" },
  delete       = { text = "-" },
  topdelete    = { text = "‾" },
  changedelete = { text = "x" },
  untracked    = { text = "┆" },
}

return {
  "lewis6991/gitsigns.nvim",
  event = { "BufReadPre", "BufNewFile" },
  opts = {
    signs = signs,
    signs_staged = signs,
  },
}
