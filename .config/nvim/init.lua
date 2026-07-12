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

vim.opt.clipboard:append('unnamedplus')
