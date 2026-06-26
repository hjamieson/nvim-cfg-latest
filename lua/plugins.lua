-- Extra setup calls for plugins.
--

require('neo-tree').setup({})
vim.keymap.set('n', '<leader>e', ':Neotree toggle<CR>')
vim.keymap.set('n', '<leader>b', ':Neotree buffers toggle<CR>')
