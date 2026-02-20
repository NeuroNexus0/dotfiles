require("neogit").setup({
  disable_signs         = false,
  disable_hint          = false,
  disable_context_highlighting = false,
  disable_commit_confirmation  = false,
  auto_refresh          = true,
  sort_branches         = "-creatordate",
  kind                  = "tab",        -- Opens in a new tab
  signs = {
    section   = { "", "" },
    item      = { "▸", "▾" },
    hunk      = { "", "" },
  },
  integrations = {
    diffview  = true,   -- Use diffview.nvim for diffs
    telescope = true,   -- Use telescope for branch picker
  },
})

-- Diffview setup
require("diffview").setup({
  enhanced_diff_hl = true,
  use_icons        = true,
})

-- Keymaps
local keymap = vim.keymap.set
keymap("n", "<leader>gg", "<cmd>Neogit<CR>",                    { desc = "Git: Open Neogit" })
keymap("n", "<leader>gc", "<cmd>Neogit commit<CR>",             { desc = "Git: Commit" })
keymap("n", "<leader>gp", "<cmd>Neogit push<CR>",               { desc = "Git: Push" })
keymap("n", "<leader>gl", "<cmd>Neogit pull<CR>",               { desc = "Git: Pull" })
keymap("n", "<leader>gb", "<cmd>Neogit branch<CR>",             { desc = "Git: Branch" })
keymap("n", "<leader>gd", "<cmd>DiffviewOpen<CR>",              { desc = "Git: Diff view" })
keymap("n", "<leader>gD", "<cmd>DiffviewClose<CR>",             { desc = "Git: Close diff" })
keymap("n", "<leader>gh", "<cmd>DiffviewFileHistory %<CR>",     { desc = "Git: File history" })
keymap("n", "<leader>gH", "<cmd>DiffviewFileHistory<CR>",       { desc = "Git: Repo history" })
