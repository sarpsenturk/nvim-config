
-- Set <space> as the leader key
-- See `:h mapleader`
-- NOTE: Must happen before plugins are loaded (otherwise wrong leader will be used)
vim.g.mapleader = ' '

require('opts')
require('autocmd')
require('keymap')
require('plugins')
require('lsp')
require('colorscheme')

