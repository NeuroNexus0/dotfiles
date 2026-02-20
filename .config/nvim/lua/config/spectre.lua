require("spectre").setup({
  color_devicons  = true,
  open_cmd        = "vnew",
  live_update     = false, -- auto update when typing
  highlight = {
    ui      = "String",
    search  = "DiffChange",
    replace = "DiffDelete",
  },
  mapping = {
    ["toggle_line"]         = { map = "dd", desc = "Toggle item" },
    ["enter_file"]          = { map = "<CR>", desc = "Open file" },
    ["send_to_qf"]          = { map = "<leader>q", desc = "Send to quickfix" },
    ["replace_cmd"]         = { map = "<leader>c", desc = "Input replace command" },
    ["show_option_menu"]    = { map = "<leader>o", desc = "Show options" },
    ["run_current_replace"] = { map = "<leader>rc", desc = "Replace current line" },
    ["run_replace"]         = { map = "<leader>R", desc = "Replace all" },
    ["change_view_mode"]    = { map = "<leader>v", desc = "Change view" },
  },
})

-- Keymaps
local keymap = vim.keymap.set
keymap("n", "<leader>sr",  '<cmd>lua require("spectre").open()<CR>',                               { desc = "Spectre: Find & Replace" })
keymap("n", "<leader>sw",  '<cmd>lua require("spectre").open_visual({select_word=true})<CR>',      { desc = "Spectre: Replace word under cursor" })
keymap("v", "<leader>sw",  '<esc><cmd>lua require("spectre").open_visual()<CR>',                   { desc = "Spectre: Replace selection" })
keymap("n", "<leader>srf", '<cmd>lua require("spectre").open_file_search({select_word=true})<CR>', { desc = "Spectre: Replace in current file" })
