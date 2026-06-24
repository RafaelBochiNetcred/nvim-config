vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

vim.g.have_nerd_font = true
-- .nvim.lua
-- vim.g.autoformat = false

require 'globals'
require 'options'
require 'keymaps'
require 'lazy-init'

require('devcontainer').setup {}
