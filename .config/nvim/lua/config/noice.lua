require("noice").setup({
  lsp = {
    -- Override markdown rendering so that cmp and other plugins use Treesitter
    override = {
      ["vim.lsp.util.convert_input_to_markdown_lines"] = true,
      ["vim.lsp.util.stylize_markdown"] = true,
      ["cmp.entry.get_documentation"] = true,
    },
    hover = { enabled = true },
    signature = { enabled = true },
  },
  presets = {
    bottom_search = true,         -- Use classic bottom cmdline for search
    command_palette = true,       -- Position cmdline + popupmenu together
    long_message_to_split = true, -- Long messages go to a split
    inc_rename = false,
    lsp_doc_border = true,        -- Add border to hover docs and signature
  },
  -- Cmdline style
  cmdline = {
    enabled = true,
    view = "cmdline_popup",
    format = {
      cmdline      = { icon = ">" },
      search_down  = { icon = "🔍 ↓" },
      search_up    = { icon = "🔍 ↑" },
      filter       = { icon = "$" },
      lua          = { icon = "☾" },
      help         = { icon = "?" },
    },
  },
  messages = {
    enabled = true,
    view = "notify",
    view_error = "notify",
    view_warn = "notify",
  },
  notify = {
    enabled = true,
    view = "notify",
  },
})
