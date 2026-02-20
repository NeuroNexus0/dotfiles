require("ibl").setup({
  indent = {
    char = "│",       -- The indent guide character
    tab_char = "│",
  },
  scope = {
    enabled = true,   -- Highlight current scope
    show_start = true,
    show_end = false,
  },
  exclude = {
    filetypes = {
      "help", "alpha", "dashboard", "neo-tree",
      "Trouble", "trouble", "lazy", "mason",
      "notify", "toggleterm", "lazyterm",
      "NvimTree",
    },
  },
})
