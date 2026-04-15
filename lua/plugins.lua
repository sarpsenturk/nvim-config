-- PLUGINS
--
-- See `:h :packadd`, `:h vim.pack`

-- Add the "nohlsearch" package to automatically disable search highlighting after
-- 'updatetime' and when going to insert mode.
vim.cmd('packadd! nohlsearch')

-- Install third-party plugins via "vim.pack.add()".

-- lualine
vim.pack.add({
	'https://github.com/nvim-tree/nvim-web-devicons',
	'https://github.com/nvim-lualine/lualine.nvim',
})
require('lualine').setup({})

-- gitsigns
vim.pack.add({
	'https://github.com/lewis6991/gitsigns.nvim',
})
require('gitsigns').setup({ signcolumn = false })

-- lspconfig
vim.pack.add({
	'https://github.com/neovim/nvim-lspconfig',
})

-- fzf-lua
vim.pack.add({
	'https://github.com/ibhagwan/fzf-lua'
})
local actions = require('fzf-lua.actions')
require('fzf-lua').setup({
    winopts = { backdrop = 85 },
    keymap = {
        builtin = {
            ["<C-f>"] = "preview-page-down",
            ["<C-b>"] = "preview-page-up",
            ["<C-p>"] = "toggle-preview",
        },
        fzf = {
            ["ctrl-a"] = "toggle-all",
            ["ctrl-t"] = "first",
            ["ctrl-g"] = "last",
            ["ctrl-d"] = "half-page-down",
            ["ctrl-u"] = "half-page-up",
        }
    },
    actions = {
        files = {
            ["ctrl-q"] = actions.file_sel_to_qf,
            ["ctrl-n"] = actions.toggle_ignore,
            ["ctrl-h"] = actions.toggle_hidden,
            ["enter"]  = actions.file_edit_or_qf,
        }
    }
})

-- nvim-treesitter
vim.pack.add({
	'https://github.com/nvim-treesitter/nvim-treesitter'
})

-- blink.cmp
vim.pack.add({
	{ src = 'https://github.com/saghen/blink.cmp', version = vim.version.range('1.*') }
})
require('blink.cmp').setup({})

