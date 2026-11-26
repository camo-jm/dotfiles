vim.api.nvim_create_autocmd('FileType', { -- treesitter autoinstall
	group = vim.api.nvim_create_augroup('treesitter-start', { clear = true }),
	callback = function(event)
		local lang = event.match
		local ok, task = pcall(require('nvim-treesitter').install, { lang })
		if ok then task:wait(10000) end
		pcall(vim.treesitter.start, event.buf, lang)
	end,
})

vim.lsp.config('lua_ls', {
  filetypes = { 'lua' },
  settings = {
    Lua = {
      diagnostics = {globals = { 'vim' },},
      workspace = { library = { '${3rd}/love2d/library'},},
   },},})
