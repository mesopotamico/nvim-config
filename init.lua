require("plugins")

require("settings")

require("keymaps")

require('plugins.lsp-zero')

require("plugins.null-ls")

vim.o.foldmethod = "syntax"       
vim.o.foldlevel = 99           -- keep all folds open
vim.o.foldenable = true        -- enable folding in general
