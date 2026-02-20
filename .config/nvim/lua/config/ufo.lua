vim.o.foldcolumn    = "1"
vim.o.foldlevel     = 99  -- Open all folds by default
vim.o.foldlevelstart = 99
vim.o.foldenable    = true

require("ufo").setup({
  -- Use LSP for folding, fallback to treesitter, then indent
  provider_selector = function(bufnr, filetype, buftype)
    return { "lsp", "indent" }
  end,

  -- Show a preview of folded lines
  fold_virt_text_handler = function(virtText, lnum, endLnum, width, truncate)
    local newVirtText = {}
    local suffix = ("  %d lines"):format(endLnum - lnum)
    local sufWidth = vim.fn.strdisplaywidth(suffix)
    local targetWidth = width - sufWidth
    local curWidth = 0
    for _, chunk in ipairs(virtText) do
      local chunkText = chunk[1]
      local chunkWidth = vim.fn.strdisplaywidth(chunkText)
      if targetWidth > curWidth + chunkWidth then
        table.insert(newVirtText, chunk)
      else
        chunkText = truncate(chunkText, targetWidth - curWidth)
        local hlGroup = chunk[2]
        table.insert(newVirtText, { chunkText, hlGroup })
        chunkWidth = vim.fn.strdisplaywidth(chunkText)
        if curWidth + chunkWidth < targetWidth then
          suffix = suffix .. (" "):rep(targetWidth - curWidth - chunkWidth)
        end
        break
      end
      curWidth = curWidth + chunkWidth
    end
    table.insert(newVirtText, { suffix, "MoreMsg" })
    return newVirtText
  end,
})

-- Keymaps
local keymap = vim.keymap.set
keymap("n", "zR", require("ufo").openAllFolds,       { desc = "Open all folds" })
keymap("n", "zM", require("ufo").closeAllFolds,      { desc = "Close all folds" })
keymap("n", "zr", require("ufo").openFoldsExceptKinds, { desc = "Open folds except kinds" })
keymap("n", "zm", require("ufo").closeFoldsWith,     { desc = "Close folds with" })
keymap("n", "K",  function()
  local winid = require("ufo").peekFoldedLinesUnderCursor()
  if not winid then
    vim.lsp.buf.hover()
  end
end, { desc = "Peek fold / LSP hover" })
