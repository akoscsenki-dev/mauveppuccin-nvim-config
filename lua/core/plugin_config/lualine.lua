local mauve, red   = "#cba6f7", "#f38ba8"
local green, peach = "#a6e3a1", "#fab387"
local base, surface = "#1e1e2e", "#313244"
local text, overlay = "#cdd6f4", "#6c7086"

local function mode(accent)
  return {
    a = { fg = base, bg = accent, gui = "bold" },
    b = { fg = accent, bg = surface },
    c = { fg = text, bg = "NONE" }, -- transparent middle
  }
end

local theme = {
  normal  = mode(mauve),
  insert  = mode(red),
  command = mode(mauve),
  visual  = mode(peach),
  replace = mode(green),
  inactive = {
    a = { fg = overlay, bg = "NONE" },
    b = { fg = overlay, bg = "NONE" },
    c = { fg = overlay, bg = "NONE" },
  },
}
require('lualine').setup {
  options = {
    icons_enabled = true,
    theme = theme,
  },
  sections = {
    lualine_c = {
      {
		    'diagnostics',
      },
    },
	lualine_a = {
		{
			'filename',
		},
	},
	lualine_x = {
		{

			'branch',
		},
	},
	lualine_b = {
		{
			'filetype',
		}
	}
  },
}
