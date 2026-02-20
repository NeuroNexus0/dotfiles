require("conform").setup({
  formatters_by_ft = {
    lua        = { "stylua" },
    python     = { "isort", "black" },
    javascript = { "prettierd", "prettier", stop_after_first = true },
    typescript = { "prettierd", "prettier", stop_after_first = true },
    javascriptreact = { "prettierd", "prettier", stop_after_first = true },
    typescriptreact = { "prettierd", "prettier", stop_after_first = true },
    json       = { "prettierd", "prettier", stop_after_first = true },
    yaml       = { "prettierd", "prettier", stop_after_first = true },
    markdown   = { "prettierd", "prettier", stop_after_first = true },
    html       = { "prettierd", "prettier", stop_after_first = true },
    css        = { "prettierd", "prettier", stop_after_first = true },
    sh         = { "shfmt" },
    go         = { "gofmt" },
    rust       = { "rustfmt" },
    c          = { "clang_format" },
    cpp        = { "clang_format" },
  },

  -- Format on save
  format_on_save = {
    timeout_ms = 1000,
    lsp_fallback = true, -- Fall back to LSP formatting if no formatter found
  },
})

-- Manual format keymap (overrides the LSP one in keymaps.lua)
vim.keymap.set({ "n", "v" }, "<leader>f", function()
  require("conform").format({
    lsp_fallback = true,
    async = false,
    timeout_ms = 1000,
  })
end, { desc = "Format file or selection" })
