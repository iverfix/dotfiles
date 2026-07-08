require('conform').setup({
  formatters_by_ft = {
    cpp = { 'clang-format' },
    c = { 'clang-format' },
    lua = { 'stylua' },
    rust = { 'rustfmt' },
    -- add more filetypes if needed
  },
  format_on_save = {
    timeout_ms = 500,
  }, -- optional: automatically format on save
})
