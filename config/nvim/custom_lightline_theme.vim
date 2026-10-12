" =============================================================================
" Filename: autoload/lightline/colorscheme/custom_lightline_theme.vim
" Author: Ethan Ng
" =============================================================================

let s:black = '#0B1011'
let s:bg = '#171F23'
let s:fg = '#fcfaf0'
let s:grey = '#252F38'
let s:altgrey = '#384958'


let s:green = '#91B88B'
let s:purple = '#C6AFE8'
let s:blue = '#91C9D8'
let s:red = '#D995AC'

let s:p = {'normal': {}, 'inactive': {}, 'insert': {}, 'replace': {}, 'visual': {}, 'tabline': {}}
let s:p.normal.left = [ [ s:bg, s:green ], [ s:fg, s:grey ] ]
let s:p.normal.right = [ [ s:fg, s:grey ], [ s:fg, s:grey ] ]
let s:p.inactive.left =  [ [ s:fg, s:grey ], [ s:fg, s:grey ] ]
let s:p.inactive.right = [ [ s:fg, s:grey ], [ s:fg, s:grey ] ]
let s:p.insert.left = [ [ s:bg, s:purple ], [ s:fg, s:grey ] ]
let s:p.replace.left = [ [ s:bg, s:red ], [ s:fg, s:grey ] ]
let s:p.visual.left = [ [ s:bg, s:blue ], [ s:fg, s:grey ] ]
let s:p.normal.middle = [ [ s:fg, s:bg ] ]
let s:p.inactive.middle = [ [ s:fg, s:bg ] ]
let s:p.tabline.left = [ [ s:fg, s:altgrey ] ]
let s:p.tabline.tabsel = [ [ s:green, s:grey ] ]
let s:p.tabline.middle = [ [ s:fg, s:black ] ]
let s:p.tabline.right = [ [ s:fg, s:altgrey] ]
" copy(s:p.normal.right)
let s:p.normal.error = [ [ s:red, s:grey ] ]
let s:p.normal.warning = [ [ s:purple, s:grey ] ]

let g:lightline#colorscheme#custom_lightline_theme#palette = lightline#colorscheme#fill(s:p)
