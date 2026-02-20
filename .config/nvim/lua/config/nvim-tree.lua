require("nvim-tree").setup({
  -- View settings
  view = {
    width = 30,
    side = "left",
    number = false,           -- Show line numbers
    relativenumber = false,   -- Show relative line numbers
  },
  
  -- Renderer settings (how things look)
  renderer = {
    group_empty = true,       -- Group empty folders (src/components/Button → src/components/Button/)
    highlight_git = true,     -- Highlight files with git status
    icons = {
      show = {
        file = true,
        folder = true,
        folder_arrow = true,
        git = true,
      },
      glyphs = {
        git = {
          unstaged = "✗",     -- Modified file
          staged = "✓",       -- Staged file
          unmerged = "",     -- Merge conflict
          renamed = "➜",      -- Renamed file
          untracked = "★",    -- New file
          deleted = "",      -- Deleted file
          ignored = "◌",      -- Ignored file
        },
      },
    },
  },
  
  -- Actions (behavior)
  actions = {
    open_file = {
      quit_on_open = false,   -- Keep tree open when opening file
      resize_window = true,   -- Resize window when opening file
      window_picker = {
        enable = true,        -- Show letters to pick which window to open in
      },
    },
  },
  
  -- Filters (what to show/hide)
  filters = {
    dotfiles = false,         -- Show hidden files (.env, .gitignore, etc.)
    custom = { 
      "node_modules",         -- Hide node_modules folder
      ".git",                 -- Hide .git folder
    },
  },
  
  -- Git integration
  git = {
    enable = true,            -- Enable git integration
    ignore = false,           -- Show files in .gitignore
  },
  
  -- File system watchers (auto-refresh)
  filesystem_watchers = {
    enable = true,            -- Auto-refresh when files change
  },
  
  -- Custom keybindings
  on_attach = function(bufnr)
    local api = require('nvim-tree.api')
    
    local function opts(desc)
      return { desc = 'nvim-tree: ' .. desc, buffer = bufnr, noremap = true, silent = true, nowait = true }
    end
    
    -- Load default mappings (Enter, a, d, r, etc.)
    api.config.mappings.default_on_attach(bufnr)
    
    -- Custom: Focus on folder (cd into it)
    vim.keymap.set('n', 'C', api.tree.change_root_to_node, opts('CD into folder'))
    
    -- Custom: Go back to parent folder
    vim.keymap.set('n', '-', api.tree.change_root_to_parent, opts('Go up'))
    
    -- Custom: Open in vertical split (easier than default 's')
    vim.keymap.set('n', 'v', api.node.open.vertical, opts('Open in vertical split'))
    
    -- Custom: Open in horizontal split (easier than default 'i')
    vim.keymap.set('n', 'h', api.node.open.horizontal, opts('Open in horizontal split'))
  end,
})
