require('options')

vim.pack.add({
	"https://github.com/EdenEast/nightfox.nvim.git",
	"https://github.com/rebelot/kanagawa.nvim.git",
	"https://github.com/thesimonho/kanagawa-paper.nvim.git",
	"https://github.com/neovim/nvim-lspconfig",
	{ src = 'https://github.com/nvim-neo-tree/neo-tree.nvim', version = vim.version.range('3') },
	'https://github.com/nvim-lua/plenary.nvim',
	'https://github.com/MunifTanjim/nui.nvim',
	'https://github.com/nvim-tree/nvim-web-devicons',
	"https://github.com/nvim-telescope/telescope.nvim",
	"https://github.com/ellisonleao/gruvbox.nvim",
})
vim.cmd.colorscheme("kanagawa")

require('lsp')
require('plugins')

require('gruvbox').setup()
