-- Extra setup calls for plugins.
--

require("neo-tree").setup({
  event_handlers = {

    {
  	event = "file_open_requested",
  	handler = function()
  	  -- auto close
  	  -- vim.cmd("Neotree close")
  	  -- OR
  	  require("neo-tree.command").execute({ action = "close" })
  	end
    },

  }
})
vim.keymap.set('n', '<leader>e', ':Neotree toggle<CR>')
vim.keymap.set('n', '<leader>b', ':Neotree buffers toggle<CR>')

-- nvim-telescope
require('telescope').setup({})
local builtin = require('telescope.builtin')
vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'Telescope find files' })
vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = 'Telescope live grep' })
vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = 'Telescope buffers' })
vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = 'Telescope help tags' })
vim.keymap.set('n', '<leader>fd', builtin.diagnostics, { desc = 'LSP Diagnostics' })
