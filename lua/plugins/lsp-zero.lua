print("1. Starting lsp-zero config")

local lsp_zero = require('lsp-zero')
print("2. lsp-zero loaded")

-- Get default capabilities from nvim-cmp
local capabilities = require('cmp_nvim_lsp').default_capabilities()

-- LSP attach configuration
lsp_zero.on_attach(function(client, bufnr)
  print("3. 🎯 LSP attached! Client: " .. client.name .. ", Buffer: " .. bufnr)
  
  local opts = { buffer = bufnr, remap = false }
  
  -- Standard LSP keymaps
  vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
  vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
  vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
  vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)
  
  -- Telescope integration
  local telescope = require('telescope.builtin')
  vim.keymap.set('n', 'gr', telescope.lsp_references, 
    vim.tbl_extend('force', opts, { desc = "LSP References" }))
  vim.keymap.set('n', 'gI', telescope.lsp_implementations, 
    vim.tbl_extend('force', opts, { desc = "LSP Implementations" }))
  vim.keymap.set('n', '<leader>gd', telescope.lsp_definitions, 
    vim.tbl_extend('force', opts, { desc = "LSP Definitions" }))
end)

print("4. on_attach configured")

-- Mason setup
require('mason').setup({})
print("5. Mason setup complete")

require('mason-lspconfig').setup({
  ensure_installed = {
    'vtsls',  -- Changed from ts_ls
    'eslint',
    'lua_ls',
  },
  handlers = {
    -- Default handler
    function(server_name)
      print("Setting up server: " .. server_name)
      require('lspconfig')[server_name].setup({
        capabilities = capabilities,
      })
    end,
    
    -- Use VTSLS instead of ts_ls
    vtsls = function()
      print("7. 🔥 Setting up vtsls")
      require('lspconfig').vtsls.setup({
        capabilities = capabilities,
        settings = {
          typescript = {
            suggest = { autoImports = true },
            inlayHints = {
              parameterNames = { enabled = "all" },
              parameterTypes = { enabled = true },
              variableTypes = { enabled = true },
              propertyDeclarationTypes = { enabled = true },
              functionLikeReturnTypes = { enabled = true },
              enumMemberValues = { enabled = true },
            },
          },
          javascript = {
            suggest = { autoImports = true },
          },
        },
      })
    end,
    
    -- ESLint
    eslint = function()
      print("6. 🔥 Setting up eslint")
      require('lspconfig').eslint.setup({
        capabilities = capabilities,
        settings = {
          format = false,
        },
      })
    end,
  },
})

print("8. Mason-lspconfig setup complete")

-- nvim-cmp setup
local cmp = require('cmp')
local cmp_action = lsp_zero.cmp_action()

cmp.setup({
  mapping = cmp.mapping.preset.insert({
    ['<Tab>'] = cmp_action.tab_complete(),
    ['<S-Tab>'] = cmp_action.select_prev_or_fallback(),
    ['<CR>'] = cmp.mapping.confirm({ select = true }),
    ['<C-Space>'] = cmp.mapping.complete(),
  }),
  sources = {
    { name = 'nvim_lsp' },
    { name = 'buffer' },
    { name = 'path' },
    { name = 'luasnip' },
  },
})

print("9. nvim-cmp setup complete")
print("✅ LSP-Zero configuration finished!")
