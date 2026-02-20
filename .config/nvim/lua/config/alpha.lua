local alpha = require("alpha")
local dashboard = require("alpha.themes.dashboard")

-- ============================================
-- HEADER (ASCII Art)
-- ============================================
dashboard.section.header.val = {
  "                                                                          ",
  "                                                     ",
  "  ███╗   ██╗███████╗ ██████╗ ██╗   ██╗██╗███╗   ███╗",
  "  ████╗  ██║██╔════╝██╔═══██╗██║   ██║██║████╗ ████║",
  "  ██╔██╗ ██║█████╗  ██║   ██║██║   ██║██║██╔████╔██║",
  "  ██║╚██╗██║██╔══╝  ██║   ██║╚██╗ ██╔╝██║██║╚██╔╝██║",
  "  ██║ ╚████║███████╗╚██████╔╝ ╚████╔╝ ██║██║ ╚═╝ ██║",
  "  ╚═╝  ╚═══╝╚══════╝ ╚═════╝   ╚═══╝  ╚═╝╚═╝     ╚═╝",
  "                                                     ",
}

-- ============================================
-- BUTTONS
-- ============================================
dashboard.section.buttons.val = {
  dashboard.button("f", "  Find File",        "<cmd>Telescope find_files<CR>"),
  dashboard.button("r", "  Recent Files",     "<cmd>Telescope oldfiles<CR>"),
  dashboard.button("g", "  Live Grep",        "<cmd>Telescope live_grep<CR>"),
  dashboard.button("s", "  Restore Session",  "<cmd>SessionRestore<CR>"),
  dashboard.button("k", "  Keybindings",      "<cmd>e ~/.config/nvim/KEYBINDINGS.txt<CR>"),
  dashboard.button("l", "  Lazy (Plugins)",   "<cmd>Lazy<CR>"),
  dashboard.button("m", "  Mason (LSP)",      "<cmd>Mason<CR>"),
  dashboard.button("q", "  Quit",             "<cmd>qa<CR>"),
}

-- ============================================
-- FOOTER (plugin count + version)
-- ============================================
local function footer()
  local stats = require("lazy").stats()
  local version = vim.version()
  return string.format(
    "⚡ %d plugins loaded  •  Neovim v%d.%d.%d",
    stats.loaded,
    version.major, version.minor, version.patch
  )
end

dashboard.section.footer.val = footer()
dashboard.section.footer.opts.hl = "Comment"
dashboard.section.header.opts.hl = "AlphaHeader"
dashboard.section.buttons.opts.hl = "AlphaButtons"

-- ============================================
-- LAYOUT
-- ============================================
dashboard.opts.layout = {
  { type = "padding", val = 4 },
  dashboard.section.header,
  { type = "padding", val = 2 },
  dashboard.section.buttons,
  { type = "padding", val = 2 },
  dashboard.section.footer,
}

alpha.setup(dashboard.opts)

-- Don't show dashboard when opening a file directly
vim.api.nvim_create_autocmd("User", {
  pattern = "AlphaReady",
  callback = function()
    vim.opt_local.showtabline = 0 -- Hide bufferline on dashboard
    vim.opt_local.laststatus = 0  -- Hide statusline on dashboard
  end,
})

vim.api.nvim_create_autocmd("BufUnload", {
  buffer = 0,
  callback = function()
    vim.opt.showtabline = 2 -- Restore bufferline
    vim.opt.laststatus = 2  -- Restore statusline
  end,
})
