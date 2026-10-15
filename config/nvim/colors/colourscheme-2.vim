" colourscheme-2.vim

hi clear
if exists("syntax_on")
  syntax reset
endif
let g:colors_name = "colourscheme-2"
set background=dark
set t_Co=256

let s:bg      = '#0B1011'
let s:fg      = '#fcfaf0'
let s:purple  = '#C6AFE8'
let s:pink    = '#D995AC'
let s:green   = '#91B88B'
let s:cyan    = '#91C9D8'
let s:slate   = '#4B606D'
let s:slate_d = '#384958'
let s:slate_x = '#252F38'
let s:panel   = '#1d232e'
let s:black   = '#0a0b0c'

function! s:hi(group, fg, bg, attr)
  let l:cmd = 'hi ' . a:group
        \ . ' guifg=' . a:fg
        \ . ' guibg=' . a:bg
        \ . ' gui='   . a:attr
        \ . ' cterm=' . (a:attr ==# 'undercurl' ? 'underline' : a:attr)
  execute l:cmd
endfunction

call s:hi('Cursor',   s:bg, s:fg, 'NONE')
call s:hi('lCursor',  s:bg, s:fg, 'NONE')
call s:hi('CursorIM', s:bg, s:fg, 'NONE')
call s:hi('TermCursor', s:bg, s:fg, 'NONE')

call s:hi('Normal',       s:fg, s:bg, 'NONE')
hi Normal ctermbg=NONE
call s:hi('EndOfBuffer',  s:bg, s:bg, 'NONE')
call s:hi('SignColumn',   s:slate, s:bg, 'NONE')
call s:hi('FoldColumn',   s:slate_d, s:bg, 'NONE')
call s:hi('LineNr',       s:slate_d, s:bg, 'NONE')
call s:hi('CursorLineNR', s:purple, s:bg, 'bold')
call s:hi('CursorLine',   'NONE', s:slate_x, 'NONE')
call s:hi('CursorColumn', 'NONE', s:slate_x, 'NONE')
call s:hi('ColorColumn',  'NONE', s:panel, 'NONE')
call s:hi('NonText',      s:slate_x, s:bg, 'NONE')
call s:hi('SpecialKey',   s:slate_x, 'NONE', 'NONE')
call s:hi('Folded',       s:slate, s:panel, 'italic')
call s:hi('Conceal',      s:slate, 'NONE', 'NONE')

call s:hi('Statement',    s:cyan, 'NONE', 'NONE')
call s:hi('Conditional',  s:cyan, 'NONE', 'NONE')
call s:hi('Repeat',       s:cyan, 'NONE', 'NONE')
call s:hi('Label',        s:cyan, 'NONE', 'italic')
call s:hi('Keyword',      s:cyan, 'NONE', 'NONE')
call s:hi('Include',      s:cyan, 'NONE', 'italic')
call s:hi('Exception',    s:pink, 'NONE', 'italic')
call s:hi('Tag',          s:cyan, 'NONE', 'NONE')

call s:hi('Function',     s:purple, 'NONE', 'bold')
call s:hi('Type',         s:purple, 'NONE', 'NONE')
call s:hi('Structure',    s:purple, 'NONE', 'NONE')
call s:hi('Typedef',      s:purple, 'NONE', 'italic')
call s:hi('StorageClass', s:cyan,   'NONE', 'italic')
call s:hi('Storage',      s:cyan,   'NONE', 'italic')
call s:hi('PreProc',      s:purple, 'NONE', 'NONE')
call s:hi('Define',       s:purple, 'NONE', 'NONE')
call s:hi('Macro',        s:purple, 'NONE', 'italic')
call s:hi('PreCondit',    s:purple, 'NONE', 'NONE')

call s:hi('Constant',     s:pink,  'NONE', 'NONE')
call s:hi('Number',       s:pink,  'NONE', 'NONE')
call s:hi('Float',        s:pink,  'NONE', 'NONE')
call s:hi('Boolean',      s:pink,  'NONE', 'bold')
call s:hi('Character',    s:green, 'NONE', 'NONE')
call s:hi('String',       s:green, 'NONE', 'NONE')
call s:hi('SpecialChar',  s:pink,  'NONE', 'NONE')
call s:hi('Special',      s:pink,  'NONE', 'NONE')

call s:hi('Identifier',   s:fg,    'NONE', 'NONE')
call s:hi('Operator',     s:slate, 'NONE', 'NONE')
call s:hi('Delimiter',    s:slate, 'NONE', 'NONE')
call s:hi('Comment',      s:slate, 'NONE', 'italic')
call s:hi('SpecialComment', s:slate, 'NONE', 'italic')
call s:hi('Debug',        s:pink,  'NONE', 'NONE')
call s:hi('Todo',         s:bg,    s:purple, 'bold')
call s:hi('Underlined',   s:cyan,  'NONE', 'underline')
call s:hi('Title',        s:fg,    'NONE', 'bold')
call s:hi('Directory',    s:cyan,  'NONE', 'bold')

call s:hi('Error',        s:pink,  'NONE', 'undercurl')
call s:hi('ErrorMsg',     s:pink,  'NONE', 'bold')
call s:hi('WarningMsg',   s:purple,'NONE', 'bold')
call s:hi('MoreMsg',      s:green, 'NONE', 'NONE')
call s:hi('Question',     s:cyan,  'NONE', 'NONE')
call s:hi('ModeMsg',      s:fg,    'NONE', 'bold')
hi SpellBad   guifg=NONE guibg=NONE gui=undercurl guisp=#D995AC cterm=underline
hi SpellCap   guifg=NONE guibg=NONE gui=undercurl guisp=#C6AFE8 cterm=underline
hi SpellRare  guifg=NONE guibg=NONE gui=undercurl guisp=#91C9D8 cterm=underline
hi SpellLocal guifg=NONE guibg=NONE gui=undercurl guisp=#91B88B cterm=underline

call s:hi('Visual',       'NONE', s:slate_d, 'NONE')
call s:hi('Search',       s:bg,   s:purple,  'NONE')
call s:hi('IncSearch',    s:bg,   s:pink,    'bold')
call s:hi('MatchParen',   s:pink, s:slate_d, 'bold')

call s:hi('Pmenu',        s:fg,   s:panel,   'NONE')
call s:hi('PmenuSel',     s:bg,   s:green,   'bold')
call s:hi('PmenuSbar',    'NONE', s:slate_x, 'NONE')
call s:hi('PmenuThumb',   'NONE', s:slate,   'NONE')
call s:hi('WildMenu',     s:bg,   s:green,   'bold')

call s:hi('StatusLine',   s:fg,   s:slate_x, 'bold')
call s:hi('StatusLineNC', s:slate,s:panel,   'NONE')
call s:hi('VertSplit',    s:slate_x, 'NONE', 'NONE')
call s:hi('TabLine',      s:slate,s:panel,   'NONE')
call s:hi('TabLineFill',  s:slate,s:panel,   'NONE')
call s:hi('TabLineSel',   s:green,s:bg,      'bold')

call s:hi('DiffAdd',      s:green, s:panel, 'NONE')
call s:hi('DiffChange',   s:cyan,  s:panel, 'NONE')
call s:hi('DiffDelete',   s:pink,  s:panel, 'NONE')
call s:hi('DiffText',     s:purple,s:slate_x, 'bold')
hi! link GitGutterAdd          DiffAdd
hi! link GitGutterChange       DiffChange
hi! link GitGutterDelete       DiffDelete
hi! link GitGutterChangeDelete DiffText
call s:hi('GitGutterAdd',          s:green,  s:bg, 'NONE')
call s:hi('GitGutterChange',       s:cyan,   s:bg, 'NONE')
call s:hi('GitGutterDelete',       s:pink,   s:bg, 'NONE')
call s:hi('GitGutterChangeDelete', s:purple, s:bg, 'NONE')

call s:hi('cssIdentifier',     s:cyan,   'NONE', 'NONE')
call s:hi('cssClassName',      s:purple, 'NONE', 'NONE')
call s:hi('cssClassNameDot',   s:slate,  'NONE', 'NONE')
call s:hi('cssAttr',           s:pink,   'NONE', 'NONE')
call s:hi('cssColor',          s:pink,   'NONE', 'NONE')
call s:hi('cssImportant',      s:pink,   'NONE', 'bold')
call s:hi('cssIncludeKeyword', s:cyan,   'NONE', 'italic')

call s:hi('javaScriptBoolean', s:pink,   'NONE', 'bold')
call s:hi('markdownLinkText',  s:cyan,   'NONE', 'underline')
call s:hi('markdownHeadingDelimiter', s:slate, 'NONE', 'NONE')
call s:hi('markdownCode',      s:green,  'NONE', 'NONE')
call s:hi('markdownBold',      s:fg,     'NONE', 'bold')
call s:hi('markdownItalic',    s:fg,     'NONE', 'italic')
hi! link markdownH1 Function
hi! link markdownH2 Function
hi! link markdownH3 Function
