require('lualine').setup {
  options = {
    icons_enabled = true,
    theme = 'gruvbox',
    component_separators = { left = '|', right = '|'},
    section_separators = { left = '', right = ''},
    disabled_filetypes = {
      statusline = {},
      winbar = {},
    },
    always_divide_middle = true,
    globalstatus = true,  -- Changed to true for single statusline across all windows
  },
  sections = {
    lualine_a = {'mode'},
    lualine_b = {
      {
        'branch',
        icon = '󰘬',  -- Just the icon, removed the fmt function
      },
      {
        'diff',
        colored = true,
        symbols = {added = '+', modified = '~', removed = '-'},
      },
      {
        'diagnostics',
        sources = {'nvim_lsp'},
        symbols = {error = 'E:', warn = 'W:', info = 'I:', hint = 'H:'},
      }
    },
    lualine_c = {
      {
        'filename',
        file_status = true,
        path = 1,
      }
    },


    lualine_x = {
      {
        function()
          local buf_clients = vim.lsp.get_clients({ bufnr = 0 })
          if #buf_clients == 0 then
            return "LSP Inactive"
          end
          
          local buf_client_names = {}
          for _, client in pairs(buf_clients) do
            table.insert(buf_client_names, client.name)
          end
          
          return "LSP: " .. table.concat(buf_client_names, ", ")
        end,
        icon = '',
      },
    },
    lualine_y = {'progress'},
    lualine_z = {},
  },
  inactive_sections = {
    lualine_a = {},
    lualine_b = {},
    lualine_c = {'filename'},
    lualine_x = {},
    lualine_y = {},
    lualine_z = {}
  },
}
