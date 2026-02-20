local wk = require("which-key")

wk.setup({
  delay = 300, -- Delay before popup appears (ms)
  icons = {
    rules = false,
  },
})

-- Register group names so which-key shows meaningful labels
wk.add({
  { "<leader>b",  group = "Buffers" },
  { "<leader>c",  group = "Codeium / Code" },
  { "<leader>d",  group = "Diagnostics" },
  { "<leader>f",  group = "Format / Find" },
  { "<leader>g",  group = "Go to / Git" },
  { "<leader>h",  group = "Git hunks" },
  { "<leader>r",  group = "Rename" },
  { "<leader>s",  group = "Search (Telescope)" },
  { "<leader>t",  group = "Toggle" },
  { "<leader>x",  group = "Close buffer" },
})
