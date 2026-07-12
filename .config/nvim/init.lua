require('vim._core.ui2').enable({
  enable = true,
  msg = {
    target = 'cmd',
    pager = { height = 0.5 },
    dialog = { height = 0.5 },
    cmd = { height = 0.5 },
    msg = { height = 0.5 },
  },
})

require('autocmds')
require('remap')
require('set')
require('plugins')
require('plugins.autocomplete')
require('plugins.telescope')
require('plugins.treesitter')
require('plugins.colors')
require('plugins.gitsigns')
require('plugins.conform')
require('plugins.lsp')
require('plugins.lualines')

vim.opt.clipboard:append('unnamedplus')
