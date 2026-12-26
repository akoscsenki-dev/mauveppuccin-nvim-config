require("codecompanion").setup({
      adapters = {
        http = {  -- older versions: put "llama" directly under adapters
          llama = function()
            return require("codecompanion.adapters").extend("openai_compatible", {
              env = { url = "http://127.0.0.1:9931" },
              schema = { model = { default = "local" } },
            })
          end,
        },
      },
      strategies = {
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
      width = 0.25,  -- fraction of the screen
    },
  },
},
    })
