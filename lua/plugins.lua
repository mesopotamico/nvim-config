-- This line ensures packer is loaded
vim.cmd [[packadd packer.nvim]]

-- Call the startup function and define plugins
return require("packer").startup(function(use)
  -- Packer manages itself
  use "wbthomason/packer.nvim"
  -- Example plugin: color scheme
  use "morhetz/gruvbox"
  -- nvim-tree file explorer
use {
  'nvim-tree/nvim-tree.lua',
  requires = {
    'nvim-tree/nvim-web-devicons',
  },
  config = require("plugins.nvimtree")
}
-- telescope
use {
  'nvim-telescope/telescope.nvim',
  requires = { {'nvim-lua/plenary.nvim'} },
  config = function()
    require('plugins.telescope')
  end
}
--Treesiter
  
use {
  'nvim-treesitter/nvim-treesitter',
  run = ':TSUpdate',
  config = function()
    require('plugins.treesitter')
  end,
}
--Mason and configs
-- LSP Zero v3.x (modern version)
use {
  'VonHeikemen/lsp-zero.nvim',
  branch = 'v3.x',  -- ✅ Changed from v2.x to v3.x
  requires = {
    -- LSP Support
    {'neovim/nvim-lspconfig'},
    {'williamboman/mason.nvim'},
    {'williamboman/mason-lspconfig.nvim'},
    -- Autocompletion
    {'hrsh7th/nvim-cmp'},
    {'hrsh7th/cmp-nvim-lsp'},
    {'hrsh7th/cmp-buffer'},
    {'hrsh7th/cmp-path'},
    {'saadparwaiz1/cmp_luasnip'},
    -- Snippets
    {'L3MON4D3/LuaSnip'},
    {'rafamadriz/friendly-snippets'},
  },
  config = function()
    print("LSP-Zero config is running!")  -- Debug message
    require('plugins.lsp-zero')
  end
}
--Harpoon
use {
  "ThePrimeagen/harpoon",
  branch = "harpoon2", -- This is critical
  requires = { "nvim-lua/plenary.nvim" },
  config = require("plugins.harpoon")
}
    --Telescope undo
use {
  'debugloop/telescope-undo.nvim',
  requires = 'nvim-telescope/telescope.nvim',
  config = function()
    require('telescope-undo')  -- No setup needed
  end
}
--lua line
--Icons lua line
use 'kyazdani42/nvim-web-devicons'
--vim-fugitive 
use 'tpope/vim-fugitive'

use {
  'lewis6991/gitsigns.nvim',
  requires = { 'nvim-lua/plenary.nvim' },
  config = function()
    require('gitsigns').setup({
      signs = {
        add = { text = '+' },
        change = { text = '~' },
        delete = { text = '-' },
        topdelete = { text = '‾' },
        changedelete = { text = '~' },
      },
    })
  end
}

use {
  'nvim-lualine/lualine.nvim',
  requires = {'kyazdani42/nvim-web-devicons', opt = true},
  config = function()
    require('plugins.lualine-config')
  end
}

end)
