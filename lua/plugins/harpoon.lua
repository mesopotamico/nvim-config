return function()
  vim.schedule(function()
    local harpoon = require("harpoon")

    harpoon:setup({
      settings = {
        save_on_toggle = false,   -- disables saving state when toggling menu
        save_on_change = false,   -- disables saving state on mark changes
        sync_on_ui_close = false, -- disables syncing on UI close
      }
    })

    local list = harpoon:list()

    vim.keymap.set("n", "<leader>a", function() list:add() end)
    vim.keymap.set("n", "<S-e>", function() harpoon.ui:toggle_quick_menu(list) end)

    vim.keymap.set("n", "<S-o>", function() list:select(1) end)
    vim.keymap.set("n", "<S-l>", function() list:select(2) end)
    vim.keymap.set("n", "<S-m>", function() list:select(3) end)
    vim.keymap.set("n", "<S-n>", function() list:select(4) end)
  end)
end
