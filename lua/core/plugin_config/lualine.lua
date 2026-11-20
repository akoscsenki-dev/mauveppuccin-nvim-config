local theme = require('lualine.themes.tokyonight-moon')
theme.normal.a.bg = "#cba6f7"
theme.normal.b.fg = "#cba6f7"
theme.normal.c.fg = "#cba6f7"

theme.insert.a.bg = "#f38ba8"
theme.insert.b.fg = "#f38ba8"
theme.command.a.bg = "#cba6f7"
theme.command.b.fg = "#cba6f7"
-- theme.insert.c.fg = "#cba6f7"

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
