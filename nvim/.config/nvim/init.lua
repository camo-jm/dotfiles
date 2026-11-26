vim.g.mapleader = ' ' -- welcome to my quite compact nvim config!
PLUGINS = true

vim.cmd('filetype plugin indent on')
vim.cmd('set tgc cul cuc nowrap nu sb scs spr sta vb list et sts=4 cc=80 ts=4 sw=2 so=10 siso=10 path+=** icm')

vim.diagnostic.config({ virtual_text = true, signs = true, severity_sort = true })

vim.keymap.set('n', '<leader>b', ':lua require("mini.git").show_at_cursor()<CR>')
vim.keymap.set('n', '<leader>f', ':lua MiniFiles.open()<CR>')
vim.keymap.set('n', '<leader>t', ':80vsplit | te<CR>')
vim.keymap.set('i', '<C-j>',     '<CR>')
vim.keymap.set('n', '<C-j>',     '<Plug>(VM-Add-Cursor-Down)')
vim.keymap.set('n', '<C-k>',     '<Plug>(VM-Add-Cursor-Up)')

-- require('plugins')
-- require('extras')
-- vim.cmd('colo slate')
--------------------------------------------------------------------------------
-- plugins.lua -----------------------------------------------------------------
--------------------------------------------------------------------------------

SETUP = { -- try doing gS in normal mode, inside the brackets (you need mini.splitjoin) --TODO add some sort of like a tatr (tsoding)
  plugins = { --TODO check if it could be changed
    list = {'https://github.com/mason-org/mason-lspconfig.nvim', 'https://github.com/mason-org/mason.nvim', 'https://github.com/neovim/nvim-lspconfig', 'https://github.com/nvim-mini/mini.nvim', 'https://github.com/nvim-treesitter/nvim-treesitter', 'https://github.com/RRethy/base16-nvim', 'https://github.com/mg979/vim-visual-multi',},
    setup = function() vim.pack.add(SETUP.plugins.list) end,
  },
  matugen = {
    plugin = pcall(require, 'matugen'),
    setup = function()
      local plug, matugen = pcall(require, 'matugen')
      if plug then matugen.setup() end end
  },
  nvim_mini = { --TODO check if mini.git is really worth it (mini.diff colors lines btw), clue, hipatterns
    list = {'align', 'bracketed', 'completion', 'cursorword', 'diff', 'files', 'git', 'icons', 'move', 'pairs', 'snippets', 'splitjoin', 'statusline', 'surround', 'tabline',},
    setup = function()
      for _, i in ipairs(SETUP.nvim_mini.list) do require("mini." .. i).setup()
      end end,
  },
  treesitter = {
    list = {'lua', 'vim', 'vimdoc', 'query', 'markdown', 'markdown_inline', 'todotxt', 'java'},
    setup = function()
      require('nvim-treesitter').install(SETUP.treesitter.list):wait(30000) end
  },
  mason = {
    list = {'bashls', 'clangd', 'expert', 'jdtls', 'lua_ls', 'pyright', 'zls', 'tinymist',},
    plugin = function() require('mason').setup() end,
    lspconfig = function()
      local list = SETUP.mason.list
      require('mason-lspconfig').setup(
        { ensure_installed = list, automatic_enable = list }) end,
    setup = function()
      local mason = SETUP.mason; mason.plugin(); mason.lspconfig();
      for _, server in ipairs(mason.list) do vim.lsp.enable(server); end end
  },
  example = {
    setup = function() end
  },
}

SETUP.plugins.setup(); for _, item in pairs(SETUP) do item.setup() end

--------------------------------------------------------------------------------
-- extras.lua ------------------------------------------------------------------
--------------------------------------------------------------------------------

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
