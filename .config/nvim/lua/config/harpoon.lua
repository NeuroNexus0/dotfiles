local harpoon = require("harpoon")

harpoon:setup({
  settings = {
    save_on_toggle = true,
    sync_on_ui_close = true,
  },
})

local keymap = vim.keymap.set

-- Add current file to harpoon
keymap("n", "<leader>ha", function() harpoon:list():add() end,            { desc = "Harpoon: Add file" })

-- Toggle harpoon quick menu
keymap("n", "<leader>hh", function() harpoon.ui:toggle_quick_menu(harpoon:list()) end, { desc = "Harpoon: Menu" })

-- Jump to harpooned files (1-4)
keymap("n", "<leader>1", function() harpoon:list():select(1) end, { desc = "Harpoon: File 1" })
keymap("n", "<leader>2", function() harpoon:list():select(2) end, { desc = "Harpoon: File 2" })
keymap("n", "<leader>3", function() harpoon:list():select(3) end, { desc = "Harpoon: File 3" })
keymap("n", "<leader>4", function() harpoon:list():select(4) end, { desc = "Harpoon: File 4" })

-- Navigate prev/next harpoon file
keymap("n", "<leader>hp", function() harpoon:list():prev() end, { desc = "Harpoon: Prev file" })
keymap("n", "<leader>hn", function() harpoon:list():next() end, { desc = "Harpoon: Next file" })
