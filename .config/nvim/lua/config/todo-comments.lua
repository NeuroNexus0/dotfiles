require("todo-comments").setup({
  signs = true,
  sign_priority = 8,
  keywords = {
    FIX  = { icon = " ", color = "error",   alt = { "FIXME", "BUG", "FIXIT", "ISSUE" } },
    TODO = { icon = " ", color = "info" },
    HACK = { icon = " ", color = "warning" },
    WARN = { icon = " ", color = "warning", alt = { "WARNING", "XXX" } },
    PERF = { icon = " ", color = "default", alt = { "OPTIM", "PERFORMANCE", "OPTIMIZE" } },
    NOTE = { icon = " ", color = "hint",    alt = { "INFO" } },
    TEST = { icon = "⏲ ", color = "test",   alt = { "TESTING", "PASSED", "FAILED" } },
  },
  highlight = {
    before        = "",
    keyword       = "wide",
    after         = "fg",
    pattern       = [[.*<(KEYWORDS)\s*:]],
    comments_only = true,
  },
  colors = {
    error   = { "DiagnosticError", "ErrorMsg", "#DC2626" },
    warning = { "DiagnosticWarn",  "WarningMsg", "#FBBF24" },
    info    = { "DiagnosticInfo",  "#2563EB" },
    hint    = { "DiagnosticHint",  "#10B981" },
    default = { "Identifier",      "#7C3AED" },
    test    = { "Identifier",      "#FF006E" },
  },
})

-- Keymaps
vim.keymap.set("n", "]t", function() require("todo-comments").jump_next() end, { desc = "Next TODO" })
vim.keymap.set("n", "[t", function() require("todo-comments").jump_prev() end, { desc = "Prev TODO" })
vim.keymap.set("n", "<leader>st", "<cmd>TodoTelescope<CR>",  { desc = "Search TODOs" })
vim.keymap.set("n", "<leader>sT", "<cmd>TodoTrouble<CR>",    { desc = "TODOs in Trouble" })
