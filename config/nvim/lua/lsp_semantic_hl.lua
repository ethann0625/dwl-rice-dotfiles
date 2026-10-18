vim.o.winborder = 'single'

-- Palette (same values as before, now named so roles are readable)
local c = {
  green  = '#91B88B',
  cyan   = '#91C9D8',
  purple = '#C6AFE8',
  pink   = '#D995AC',

  bg      = '#0B1011',
  panel   = '#171F23',
  slate_x = '#252F38',
  slate_d = '#384958',
  slate   = '#4B606D',
  fg      = '#fcfaf0',
}

local function apply()
  local hl = function(group, opts) vim.api.nvim_set_hl(0, group, opts) end

  -- Diagnostics 
  hl('DiagnosticSignError', { fg = c.pink,   bg = 'NONE' })
  hl('DiagnosticSignWarn',  { fg = c.purple, bg = 'NONE' })
  hl('DiagnosticSignInfo',  { fg = c.cyan,   bg = 'NONE' })
  hl('DiagnosticSignHint',  { fg = c.slate,  bg = 'NONE' })

  hl('DiagnosticError', { fg = c.pink })
  hl('DiagnosticWarn',  { fg = c.purple })
  hl('DiagnosticInfo',  { fg = c.cyan })
  hl('DiagnosticHint',  { fg = c.slate })

  hl('DiagnosticUnderlineError', { undercurl = true, sp = c.pink })
  hl('DiagnosticUnderlineWarn',  { undercurl = true, sp = c.purple })
  hl('DiagnosticUnderlineInfo',  { undercurl = true, sp = c.cyan })
  hl('DiagnosticUnderlineHint',  { undercurl = true, sp = c.slate })
  hl('DiagnosticUnnecessary',    { fg = c.slate, italic = true })
  hl('DiagnosticDeprecated',     { strikethrough = true, sp = c.slate })

  -- Float menus
  hl('NormalFloat', { fg = c.fg,    bg = c.panel })
  hl('FloatBorder', { fg = c.slate, bg = c.panel })
  hl('FloatTitle',  { fg = c.fg,    bg = c.panel, bold = true })

  -- LSP reference highlighting (word under cursor)
--  hl('LspReferenceText',  { bg = c.slate_x })
--  hl('LspReferenceRead',  { bg = c.slate_x })
--  hl('LspReferenceWrite', { bg = c.slate_x, underline = true })

  -- Semantic tokens, definitions 
  hl('@lsp.type.function',      { fg = c.fg, bold = true })
  hl('@lsp.type.method',        { fg = c.fg, bold = true })
  hl('@lsp.type.macro',         { fg = c.purple, italic = true })
  hl('@lsp.type.decorator',     { fg = c.purple, italic = true })
  hl('@lsp.type.annotation',    { fg = c.purple, italic = true })

  hl('@lsp.type.type',          { fg = c.cyan, bold = true })
  hl('@lsp.type.class',         { fg = c.green, bold = true })
  hl('@lsp.type.struct',        { fg = c.green, bold = true })
  hl('@lsp.type.interface',     { fg = c.green, bold = true, italic = true })
  hl('@lsp.type.enum',          { fg = c.green, bold = true })
  hl('@lsp.type.namespace',     { fg = c.green })
  hl('@lsp.type.typeParameter', { fg = c.cyan, italic = true })

  -- Values (cyan / green) 
  hl('@lsp.type.enumMember',    { fg = c.cyan, bold = true })
  hl('@lsp.type.number',        { fg = c.cyan })
  hl('@lsp.type.boolean',       { fg = c.cyan, bold = true })
  hl('@lsp.type.regexp',        { fg = c.pink })
  hl('@lsp.type.string',        { fg = c.green })
  hl('@lsp.typemod.variable.readonly', { fg = c.cyan })   -- constants

  -- skeleton (purple) 
  hl('@lsp.type.keyword',       { fg = c.purple })
  hl('@lsp.type.modifier',      { fg = c.purple, italic = true })  -- public, static, final

  -- plain / quiet 
  hl('@lsp.type.variable',      { fg = c.fg })
  hl('@lsp.type.property',      { fg = c.fg })
  hl('@lsp.type.parameter',     { fg = c.fg, italic = true })
  hl('@lsp.type.operator',      { fg = c.slate })
  hl('@lsp.type.comment',       { fg = c.slate, italic = true })

  -- Modifiers
  hl('@lsp.mod.deprecated',     { strikethrough = true })

  -- Java-specific 
  hl('@lsp.type.javaMethodDecl', { fg = c.fg, bold = true })
end

apply()

-- Re-apply if the colorscheme is reloaded, since :colorscheme clears highlights
vim.api.nvim_create_autocmd('ColorScheme', {
  group = vim.api.nvim_create_augroup('SemanticHighlights', { clear = true }),
  callback = apply,
})
