local SETUP = { -- try doing gS in normal mode, inside the brackets (you need mini.splitjoin) --TODO add some sort of like a tatr (tsoding)
  plugins = { --TODO check if it could be changed
    list = {'https://github.com/mason-org/mason-lspconfig.nvim', 'https://github.com/mason-org/mason.nvim', 'https://github.com/neovim/nvim-lspconfig', 'https://github.com/nvim-mini/mini.nvim', 'https://github.com/nvim-treesitter/nvim-treesitter', 'https://github.com/RRethy/base16-nvim',},
    setup = function() vim.pack.add(SETUP.plugins.list) end,
  },
  matugen = {
    plugin = pcall(require, 'matugen'),
    setup = function()
      local plug, matugen = pcall(require, 'matugen')
      if plug then matugen.setup() end end
  },
  nvim_mini = { --TODO check if mini.git is really worth it (mini.diff colors lines btw), clue, hipatterns
    list = {'snippets', 'bracketed', 'completion', 'cursorword', 'diff', 'files', 'git', 'icons', 'move', 'pairs', 'splitjoin', 'surround', 'tabline', 'align',},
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

SETUP.plugins.setup()
for _, item in pairs(SETUP) do item.setup() end

return SETUP
