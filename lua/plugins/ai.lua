return {
  "olimorris/codecompanion.nvim",
  version = "^19.0.0",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-treesitter/nvim-treesitter",
  },
  opts = {
    adapters = {
      http = {
        llama = function()
          return require("codecompanion.adapters").extend("openai_compatible", {
            env = { url = "http://127.0.0.1:9931" },
            schema = { model = { default = "local" } },
          })
        end,
      },
    },
    interactions = {
      chat   = { adapter = "llama" },
      inline = { adapter = "llama" },
    },
    mcp = {
      servers = {
        ["ddg-search"] = {
          cmd = {
            vim.fn.expand("~/.venvs/ddg/bin/python"),
            vim.fn.expand("~/.local/bin/ddg_mcp.py"),
            "--stdio",
          },
        },
      },
      opts = {
        default_servers = { "ddg-search" },
      },
    },
    display = {
      chat = {
        window = {
          layout = "vertical",
          position = "right",
          width = 0.25, -- fraction of the screen
        },
      },
    },
  },
}
