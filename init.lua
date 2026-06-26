require('options')

vim.pack.add({
	"https://github.com/thesimonho/kanagawa-paper.nvim.git",
	"https://github.com/neovim/nvim-lspconfig",
	{ src = 'https://github.com/nvim-neo-tree/neo-tree.nvim', version = vim.version.range('3') },
	'https://github.com/nvim-lua/plenary.nvim',
	'https://github.com/MunifTanjim/nui.nvim',
	'https://github.com/nvim-tree/nvim-web-devicons',
})
vim.cmd.colorscheme("kanagawa-paper")

require('lsp')
require('plugins')
