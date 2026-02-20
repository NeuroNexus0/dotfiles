local keymap = vim.keymap.set

-- ============================================
-- GENERAL
-- ============================================
keymap('n', '<leader>w', ':w<CR>', { desc = 'Save file' })
keymap('n', '<C-s>', ':w<CR>', { desc = 'Save file' })
keymap('i', '<C-s>', '<Esc>:w<CR>a', { desc = 'Save file (insert mode)' })
keymap('n', '<leader>q', ':q<CR>', { desc = 'Quit' })
keymap('n', '<C-w>', ':bdelete<CR>', { desc = 'Close current buffer tab' })
-- Note: <leader>x is defined below in the buffer section as :bdelete

-- ============================================
-- FILE TREE & TERMINAL
-- ============================================
keymap('n', '<leader>e', ':NvimTreeToggle<CR>', { desc = 'Toggle file tree' })
keymap('n', '<C-t>', ':ToggleTerm<CR>', { desc = 'Toggle terminal' })
keymap('t', '<C-t>', '<C-\\><C-n>:ToggleTerm<CR>', { desc = 'Toggle terminal' })
keymap('t', '<Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })

-- ============================================
-- WINDOW NAVIGATION
-- ============================================
keymap('n', '<C-h>', '<C-w>h', { desc = 'Move to left window' })
keymap('n', '<C-j>', '<C-w>j', { desc = 'Move to bottom window' })
keymap('n', '<C-k>', '<C-w>k', { desc = 'Move to top window' })
keymap('n', '<C-l>', '<C-w>l', { desc = 'Move to right window' })

-- ============================================
-- MOVE TO SPECIFIC LINE
-- ============================================
keymap('n', '<leader>gg', ':lua vim.ui.input({prompt="Go to line: "}, function(input) if input then vim.cmd(input) end end)<CR>', { desc = 'Go to line (prompt)' })

-- ============================================
-- COPY/PASTE (YANK)
-- ============================================
keymap('n', '<leader>y', '"+y', { desc = 'Copy to system clipboard' })
keymap('v', '<leader>y', '"+y', { desc = 'Copy to system clipboard' })
keymap('n', '<leader>p', '"+p', { desc = 'Paste from system clipboard' })
keymap('v', '<leader>p', '"+p', { desc = 'Paste from system clipboard' })
keymap('n', '<leader>ya', 'gg"+yG', { desc = 'Copy entire file' })

-- ============================================
-- SELECTION (VISUAL MODE)
-- ============================================
keymap('v', '<', '<gv', { desc = 'Indent left' })
keymap('v', '>', '>gv', { desc = 'Indent right' })
keymap('n', '<C-a>', 'ggVG', { desc = 'Select all' })

-- ============================================
-- TELESCOPE (Fuzzy Finder)
-- ============================================
keymap('n', '<leader>sf', '<cmd>Telescope find_files<CR>',               { desc = 'Search files' })
keymap('n', '<leader>sg', '<cmd>Telescope live_grep<CR>',                { desc = 'Search by grep' })
keymap('n', '<leader>sb', '<cmd>Telescope buffers<CR>',                  { desc = 'Search buffers' })
keymap('n', '<leader>sh', '<cmd>Telescope help_tags<CR>',                { desc = 'Search help' })
keymap('n', '<leader>sr', '<cmd>Telescope oldfiles<CR>',                 { desc = 'Recent files' })
keymap('n', '<leader>sc', '<cmd>Telescope commands<CR>',                 { desc = 'Search commands' })
keymap('n', '<leader>sk', '<cmd>Telescope keymaps<CR>',                  { desc = 'Search keymaps' })
keymap('n', '<leader>sd', '<cmd>Telescope diagnostics<CR>',              { desc = 'Search diagnostics' })
keymap('n', '<leader>ss', '<cmd>Telescope lsp_document_symbols<CR>',     { desc = 'Search document symbols' })
keymap('n', '<leader>sw', '<cmd>Telescope grep_string<CR>',              { desc = 'Search word under cursor' })
keymap('n', '<leader>/', '<cmd>Telescope current_buffer_fuzzy_find<CR>', { desc = 'Fuzzy find in buffer' })

-- ============================================
-- LSP (Language Server) - CODE INTELLIGENCE
-- ============================================
keymap('n', 'gd', vim.lsp.buf.definition,   { desc = 'Go to definition' })
keymap('n', 'gD', vim.lsp.buf.declaration,  { desc = 'Go to declaration' })
keymap('n', 'gr', vim.lsp.buf.references,   { desc = 'Show references' })
keymap('n', 'gi', vim.lsp.buf.implementation, { desc = 'Go to implementation' })
keymap('n', 'K',  vim.lsp.buf.hover,        { desc = 'Hover documentation' })
keymap('n', '<leader>rn', vim.lsp.buf.rename,       { desc = 'Rename symbol' })
keymap('n', '<leader>ca', vim.lsp.buf.code_action,  { desc = 'Code action' })
-- Note: <leader>f format is handled by conform.nvim (lua/config/conform.lua)

-- ============================================
-- DIAGNOSTICS (Errors/Warnings)
-- ============================================
keymap('n', '[d', vim.diagnostic.goto_prev, { desc = 'Previous diagnostic' })
keymap('n', ']d', vim.diagnostic.goto_next, { desc = 'Next diagnostic' })
keymap('n', '<leader>d', vim.diagnostic.open_float, { desc = 'Show diagnostic' })
keymap('n', '<leader>dl', ':Trouble<CR>', { desc = 'Show all diagnostics' })
-- ============================================
-- BUFFER/TAB NAVIGATION
-- ============================================
-- Switch between buffers (tabs)
keymap('n', '<Tab>', ':BufferLineCycleNext<CR>', { desc = 'Next buffer' })
keymap('n', '<S-Tab>', ':BufferLineCyclePrev<CR>', { desc = 'Previous buffer' })

-- Go to specific buffer by number (5-9, since 1-4 are used by Harpoon)
keymap('n', '<leader>5', ':BufferLineGoToBuffer 5<CR>', { desc = 'Go to buffer 5' })
keymap('n', '<leader>6', ':BufferLineGoToBuffer 6<CR>', { desc = 'Go to buffer 6' })
keymap('n', '<leader>7', ':BufferLineGoToBuffer 7<CR>', { desc = 'Go to buffer 7' })
keymap('n', '<leader>8', ':BufferLineGoToBuffer 8<CR>', { desc = 'Go to buffer 8' })
keymap('n', '<leader>9', ':BufferLineGoToBuffer 9<CR>', { desc = 'Go to buffer 9' })

-- Close buffer (keep window open)
keymap('n', '<leader>x', ':bdelete<CR>', { desc = 'Close buffer' })
keymap('n', '<leader>X', ':bdelete!<CR>', { desc = 'Force close buffer' })

-- Close all buffers except current
keymap('n', '<leader>bo', ':BufferLineCloseOthers<CR>', { desc = 'Close other buffers' })

-- Close buffers to the right/left
keymap('n', '<leader>br', ':BufferLineCloseRight<CR>', { desc = 'Close buffers to right' })
keymap('n', '<leader>bl', ':BufferLineCloseLeft<CR>', { desc = 'Close buffers to left' })

-- Move buffer left/right
keymap('n', '<leader><', ':BufferLineMovePrev<CR>', { desc = 'Move buffer left' })
keymap('n', '<leader>>', ':BufferLineMoveNext<CR>', { desc = 'Move buffer right' })

-- Pick buffer (interactive)
keymap('n', '<leader>bp', ':BufferLinePick<CR>', { desc = 'Pick buffer' })

-- ============================================
-- CODEIUM (AI Code Completion via codeium.nvim)
-- Note: using Exafunction/codeium.nvim (Lua plugin), NOT codeium.vim (VimScript)
-- Tab/S-Tab navigation is handled by nvim-cmp in lua/config/completion.lua
-- ============================================

-- Accept virtual text suggestion (Alt+L)
keymap('i', '<M-l>', function()
  return require('codeium.virtual_text').accept()
end, { expr = true, silent = true, desc = 'Codeium: Accept suggestion' })

-- Next virtual text suggestion
keymap('i', '<M-]>', function()
  return require('codeium.virtual_text').cycle_or_complete()
end, { expr = true, silent = true, desc = 'Codeium: Next suggestion' })

-- Previous virtual text suggestion
keymap('i', '<M-[>', function()
  return require('codeium.virtual_text').cycle_or_complete(-1)
end, { expr = true, silent = true, desc = 'Codeium: Previous suggestion' })

-- Dismiss suggestion
keymap('i', '<C-]>', function()
  return require('codeium.virtual_text').clear()
end, { expr = true, silent = true, desc = 'Codeium: Dismiss' })

-- Toggle Codeium on/off
keymap('n', '<leader>ct', function()
  require('codeium.virtual_text').toggle()
end, { desc = 'Codeium: Toggle' })

-- Manually trigger completion
keymap('i', '<M-\\>', function()
  return require('codeium.virtual_text').complete()
end, { expr = true, silent = true, desc = 'Codeium: Trigger completion' })
