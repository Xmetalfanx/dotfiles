-- Keymaps for window navigation
local opts = { noremap = true, silent = true }

-- Ctrl+Arrow for moving between splits
vim.keymap.set('n', '<C-Left>',  '<C-w>h', opts)
vim.keymap.set('n', '<C-Right>', '<C-w>l', opts)
vim.keymap.set('n', '<C-Up>',    '<C-w>k', opts)
vim.keymap.set('n', '<C-Down>',  '<C-w>j', opts)
