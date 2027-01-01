local function colors()
  local mauve, dark, darker, muted = "#cba6f7", "#1e1e2e", "#11111b", "#6c7086"
  local set = vim.api.nvim_set_hl

  set(0, "TabLineFill", { bg = "NONE" })
  set(0, "Tab",        { fg = muted, bg = dark })
  set(0, "TabEdge",    { fg = dark, bg = "NONE" })
  set(0, "TabSel",     { fg = darker, bg = mauve, bold = true })
  set(0, "TabSelEdge", { fg = mauve, bg = "NONE" })
end

function _G.Tabline()
  local out = { " " }
  local ok, devicons = pcall(require, "nvim-web-devicons")

  for _, b in ipairs(vim.fn.getbufinfo({ buflisted = 1 })) do
    local hl = b.bufnr == vim.api.nvim_get_current_buf() and "TabSel" or "Tab"
    local name = b.name == "" and "[No Name]" or vim.fn.fnamemodify(b.name, ":t")
    local icon = ok and devicons.get_icon(name, nil, { default = true }) or ""

    local errors = #vim.diagnostic.get(b.bufnr, { severity = vim.diagnostic.severity.ERROR })
    local info = (errors > 0 and "  \u{f057} " .. errors or "")
      .. (b.changed == 1 and "  ●" or "")

    table.insert(out, ("%%#%sEdge#\u{e0ba}%%#%s# %s %s%s %%#%sEdge#\u{e0bc} ")
      :format(hl, hl, icon, name:gsub("%%", "%%%%"), info, hl))
  end

  return table.concat(out) .. "%#TabLineFill#"
end


colors()
vim.api.nvim_create_autocmd("ColorScheme", { callback = colors })
vim.api.nvim_create_autocmd("DiagnosticChanged", { command = "redrawtabline" })
vim.o.showtabline = 2
vim.o.tabline = "%!v:lua.Tabline()"
