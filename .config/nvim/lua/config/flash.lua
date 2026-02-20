require("flash").setup({
  modes = {
    -- Regular flash jump (s/S)
    char = {
      enabled = true,
      jump_labels = true,
    },
    -- Treesitter-aware selection
    treesitter = {
      labels = "abcdefghijklmnopqrstuvwxyz",
    },
  },
  label = {
    uppercase = false,
    rainbow = { enabled = true, shade = 5 },
  },
})

local keymap = vim.keymap.set

-- Jump anywhere on screen with 2-3 keystrokes
keymap({ "n", "x", "o" }, "s",     function() require("flash").jump() end,              { desc = "Flash: Jump" })
keymap({ "n", "x", "o" }, "S",     function() require("flash").treesitter() end,        { desc = "Flash: Treesitter select" })
keymap("o",               "r",     function() require("flash").remote() end,            { desc = "Flash: Remote" })
keymap({ "o", "x" },      "R",     function() require("flash").treesitter_search() end, { desc = "Flash: Treesitter search" })
keymap("c",               "<C-s>", function() require("flash").toggle() end,            { desc = "Flash: Toggle search" })
