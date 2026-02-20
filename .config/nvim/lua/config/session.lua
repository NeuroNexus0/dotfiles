require("auto-session").setup({
  log_level = "error",
  auto_session_suppress_dirs = { "~/", "~/Downloads", "/" },
  auto_session_use_git_branch = true, -- Different session per git branch

  -- Auto save/restore
  auto_save_enabled = true,
  auto_restore_enabled = true,

  -- Session lens (Telescope integration)
  session_lens = {
    load_on_setup = true,
    previewer = false,
    theme_conf = { border = true },
  },
})

-- Keymaps (under <leader>S to avoid clash with Telescope <leader>s)
vim.keymap.set("n", "<leader>Ss", "<cmd>SessionSave<CR>",    { desc = "Save session" })
vim.keymap.set("n", "<leader>Sl", "<cmd>SessionRestore<CR>", { desc = "Restore session" })
vim.keymap.set("n", "<leader>Sd", "<cmd>SessionDelete<CR>",  { desc = "Delete session" })
vim.keymap.set("n", "<leader>Sf", "<cmd>Telescope session-lens<CR>", { desc = "Find session" })
