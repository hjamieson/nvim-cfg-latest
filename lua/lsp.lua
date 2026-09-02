vim.diagnostic.config({
	virtual_text = {
		prefix = '⛳️',
		source = 'if_many',
	},
})

vim.api.nvim_create_autocmd('LspAttach', {
	callback = function(args)
		local client = vim.lsp.get_client_by_id(args.data.client_id)

		if client:supports_method('textDocument/formatting') then
			-- register the BufWritePre autocmd here, scoped to args.buf
			vim.api.nvim_create_autocmd('BufWritePre', {
				buffer = args.buf,
				callback = function()
					vim.lsp.buf.format({ bufnr = args.buf, id = client.id })
				end,
			})
		end

		if client:supports_method('textDocument/completion') then
			vim.lsp.completion.enable(true, client.id, args.buf, { autotrigger = true })
		end

		if client:supports_method('textDocument/inlayHint') then
			vim.lsp.inlay_hint.enable(true, { bufnr = args.buf })
		end
	end,
})

-- lets tell lua about the 'vim' global:
vim.lsp.config('lua_ls', {
	settings = {
		Lua = {
			diagnostics = {
				globals = { 'vim' },
			},
		},
	},
})

-- last thing we do is call enable.
vim.lsp.enable('rust_analyzer')
vim.lsp.enable('lua_ls')
vim.lsp.enable("basedpyright")
vim.lsp.enable("ruff")
vim.lsp.enable("gopls")

-- add some shortcuts:
vim.keymap.set('n', ']d', vim.diagnostic.goto_next)
vim.keymap.set('n', '[d', vim.diagnostic.goto_prev)
vim.keymap.set('n', '<leader>E', vim.diagnostic.open_float, { desc = 'open float' })

-- adding completeopt here until I find a better place:
vim.o.completeopt = 'menu,menuone,noselect,fuzzy'

-- setting well-known alternative for grr:
vim.keymap.set({ 'n', 'v' }, '<leader>ca', vim.lsp.buf.code_action)
