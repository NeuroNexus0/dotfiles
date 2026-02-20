-- Leader key
vim.g.mapleader = " "

-- Display
vim.opt.number = true              -- Line numbers
vim.opt.relativenumber = true      -- Relative line numbers
vim.opt.cursorline = true          -- Highlight current line
vim.opt.termguicolors = true       -- Better colors
vim.opt.signcolumn = "yes"         -- Always show sign column
vim.opt.wrap = false               -- Don't wrap lines
vim.opt.scrolloff = 8              -- Keep 8 lines visible when scrolling

-- Indentation
vim.opt.tabstop = 2                -- Tab = 2 spaces
vim.opt.shiftwidth = 2             -- Indent = 2 spaces
vim.opt.expandtab = true           -- Use spaces not tabs
vim.opt.smartindent = true         -- Smart auto-indent

-- Search
vim.opt.ignorecase = true          -- Case insensitive search
vim.opt.smartcase = true           -- Unless you use capitals
vim.opt.hlsearch = false           -- Don't highlight searches

-- Splits
vim.opt.splitbelow = true          -- Horizontal splits go below
vim.opt.splitright = true          -- Vertical splits go right

-- Other
vim.opt.mouse = "a"                -- Enable mouse
vim.opt.clipboard = "unnamedplus"  -- Use system clipboard
vim.opt.swapfile = false           -- No swap files
vim.opt.backup = false             -- No backup files
vim.opt.undofile = true            -- Persistent undo
vim.opt.updatetime = 250           -- Faster completion

-- Diagnostics (error/warning display)
vim.diagnostic.config({
  virtual_text = true,             -- Show errors inline
  signs = true,                    -- Show error signs in gutter
  underline = true,                -- Underline errors
  update_in_insert = false,        -- Don't update in insert mode
  severity_sort = true,            -- Sort by severity
})

-- Diagnostic signs
local signs = { Error = " ", Warn = " ", Hint = " ", Info = " " }
for type, icon in pairs(signs) do
  local hl = "DiagnosticSign" .. type
  vim.fn.sign_define(hl, { text = icon, texthl = hl, numhl = hl })
end
