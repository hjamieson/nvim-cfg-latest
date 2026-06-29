local plugs = vim.pack.get()

-- print(vim.inspect(plugs[1].spec.name))
for i, plug in ipairs(plugs) do
	print(plug.spec.name)
end

