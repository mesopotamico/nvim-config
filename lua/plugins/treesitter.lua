require('nvim-treesitter.configs').setup {
  -- Which parsers to install? (choose what you want)
  ensure_installed = { "typescript", "javascript", "tsx", "json", "lua", "python" },

  -- Install parsers synchronously (only recommended on initial install)
  sync_install = false,

  -- Automatically install missing parsers when entering buffer
  auto_install = true,

  highlight = {
    enable = false,              -- false will disable the whole extension
    additional_vim_regex_highlighting = false, -- disable vim regex highlights (let treesitter do the work)
  },

  indent = {
    enable = false,
  },

  textobjects = {
    enable = true,
    -- Here you can configure textobjects from the textobjects plugin
  },
}
