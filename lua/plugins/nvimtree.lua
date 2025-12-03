    -- ~/.config/nvim/lua/plugins/nvimtree.lua
return function()
  require("nvim-tree").setup({
    view = {
      width = 30,
      side = "left",
    },
    renderer = {
      group_empty = true,
    },
    actions = {
      change_dir = {
        enable = true,
        global = false,
        restrict_above_cwd = false,
      },
      use_system_clipboard = true,
    },
    update_focused_file = {
      enable = true,
      update_cwd = true,
    },
    diagnostics = {
      enable = false,
      show_on_dirs = true,
    },
  })
end
