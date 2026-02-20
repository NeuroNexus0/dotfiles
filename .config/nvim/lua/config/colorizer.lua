require("colorizer").setup({
  filetypes = {
    "*", -- Enable for all filetypes
    css        = { css = true },       -- Full CSS support
    scss       = { css = true },
    html       = { names = true },
    javascript = { names = false },
    typescript = { names = false },
    lua        = { names = false },
  },
  user_default_options = {
    RGB      = true,   -- #RGB hex codes
    RRGGBB   = true,   -- #RRGGBB hex codes
    names    = false,  -- "blue" color names (can be noisy)
    RRGGBBAA = true,   -- #RRGGBBAA hex codes
    AARRGGBB = false,
    rgb_fn   = true,   -- CSS rgb() and rgba()
    hsl_fn   = true,   -- CSS hsl() and hsla()
    css      = false,
    css_fn   = false,
    mode     = "background", -- Show color as background highlight
    tailwind = true,   -- Tailwind CSS color names
    virtualtext = "■",
  },
  buftypes = {},
})

vim.keymap.set("n", "<leader>tc", "<cmd>ColorizerToggle<CR>", { desc = "Toggle colorizer" })
