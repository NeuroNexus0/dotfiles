-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

-- Plugin specifications
require("lazy").setup({

  -- ============================================
  -- COLORSCHEME
  -- ============================================
  {
    "folke/tokyonight.nvim",
    lazy = false,
    priority = 1000, -- Load before everything else
    config = function()
      require("tokyonight").setup({
        style = "night",        -- night | storm | moon | day
        transparent = true,     -- works with transparent.nvim
        terminal_colors = true,
        styles = {
          comments = { italic = true },
          keywords = { italic = true },
          sidebars = "dark",
          floats = "dark",
        },
      })
      vim.cmd("colorscheme tokyonight")
    end,
  },

  -- ============================================
  -- FILE TREE
  -- ============================================
  {
    "nvim-tree/nvim-tree.lua",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      require("config.nvim-tree")
    end,
  },

  -- ============================================
  -- FUZZY FINDER
  -- ============================================
  {
    "nvim-telescope/telescope.nvim",
    branch = "0.1.x",
    dependencies = {
      "nvim-lua/plenary.nvim",
      { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
      "nvim-tree/nvim-web-devicons",
    },
    config = function()
      require("config.telescope")
    end,
  },

  -- ============================================
  -- TERMINAL
  -- ============================================
  {
    "akinsho/toggleterm.nvim",
    version = "*",
    config = function()
      require("config.toggleterm")
    end,
  },

  -- ============================================
  -- SYNTAX HIGHLIGHTING
  -- ============================================
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    config = function()
      require("config.treesitter")
    end,
  },

  -- ============================================
  -- GIT
  -- ============================================
  {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPre", "BufNewFile" },
    config = function()
      require("config.gitsigns")
    end,
  },

  -- ============================================
  -- LSP STACK
  -- ============================================
  {
    "williamboman/mason.nvim",
    config = function()
      require("mason").setup({
        ui = {
          icons = {
            package_installed = "✓",
            package_pending = "➜",
            package_uninstalled = "✗",
          },
        },
      })
    end,
  },

  {
    "williamboman/mason-lspconfig.nvim",
    dependencies = { "williamboman/mason.nvim" },
  },

  {
    "neovim/nvim-lspconfig",
    dependencies = {
      "williamboman/mason.nvim",
      "williamboman/mason-lspconfig.nvim",
      "hrsh7th/cmp-nvim-lsp",
    },
    config = function()
      require("config.lsp")
    end,
  },

  -- ============================================
  -- FORMATTING
  -- ============================================
  {
    "stevearc/conform.nvim",
    event = { "BufWritePre" },
    config = function()
      require("config.conform")
    end,
  },

  -- ============================================
  -- AUTOCOMPLETION
  -- ============================================
  {
    "hrsh7th/nvim-cmp",
    dependencies = {
      "hrsh7th/cmp-nvim-lsp",
      "hrsh7th/cmp-buffer",
      "hrsh7th/cmp-path",
      "L3MON4D3/LuaSnip",
      "saadparwaiz1/cmp_luasnip",
      "rafamadriz/friendly-snippets", -- Extra snippet collection
    },
    config = function()
      require("config.completion")
    end,
  },

  -- ============================================
  -- STATUS LINE
  -- ============================================
  {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      require("config.lualine")
    end,
  },

  -- ============================================
  -- BUFFER/TAB LINE
  -- ============================================
  {
    "akinsho/bufferline.nvim",
    version = "*",
    dependencies = "nvim-tree/nvim-web-devicons",
    config = function()
      require("config.bufferline")
    end,
  },

  -- ============================================
  -- DIAGNOSTICS
  -- ============================================
  {
    "folke/trouble.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      require("config.trouble")
    end,
  },

  -- ============================================
  -- EDITING ENHANCEMENTS
  -- ============================================

  -- Auto close brackets, quotes, etc.
  {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    config = function()
      require("config.autopairs")
    end,
  },

  -- Smart commenting (gcc, gc in visual)
  {
    "numToStr/Comment.nvim",
    event = { "BufReadPre", "BufNewFile" },
    config = function()
      require("Comment").setup()
    end,
  },

  -- Surround text with brackets/quotes (ys, cs, ds)
  {
    "kylechui/nvim-surround",
    version = "*",
    event = "VeryLazy",
    config = function()
      require("nvim-surround").setup()
    end,
  },

  -- Indent guides
  {
    "lukas-reineke/indent-blankline.nvim",
    main = "ibl",
    event = { "BufReadPre", "BufNewFile" },
    config = function()
      require("config.indent-blankline")
    end,
  },

  -- ============================================
  -- WHICH-KEY (keymap hints)
  -- ============================================
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    config = function()
      require("config.which-key")
    end,
  },

  -- ============================================
  -- DASHBOARD (startup screen)
  -- ============================================
  {
    "goolord/alpha-nvim",
    event = "VimEnter",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      require("config.alpha")
    end,
  },

  -- ============================================
  -- SESSION MANAGEMENT
  -- ============================================
  {
    "rmagatti/auto-session",
    lazy = false,
    config = function()
      require("config.session")
    end,
  },

  -- ============================================
  -- BETTER UI (notifications, cmdline, messages)
  -- ============================================
  {
    "rcarriga/nvim-notify",
    lazy = false,
    config = function()
      require("notify").setup({
        background_colour = "#000000",
        timeout = 3000,
        max_width = 60,
        render = "compact",
        stages = "fade_in_slide_out",
      })
      vim.notify = require("notify") -- Override default vim.notify
    end,
  },

  {
    "folke/noice.nvim",
    event = "VeryLazy",
    dependencies = {
      "MunifTanjim/nui.nvim",
      "rcarriga/nvim-notify",
    },
    config = function()
      require("config.noice")
    end,
  },

    -- ============================================
  -- HARPOON - instant file navigation
  -- ============================================
  {
    "ThePrimeagen/harpoon",
    branch = "harpoon2",
    dependencies = { "nvim-lua/plenary.nvim" },
    config = function()
      require("config.harpoon")
    end,
  },

  -- ============================================
  -- TODO COMMENTS - highlight TODOs/FIXMEs
  -- ============================================
  {
    "folke/todo-comments.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    event = "BufReadPost",
    config = function()
      require("config.todo-comments")
    end,
  },

  -- ============================================
  -- FLASH - fast cursor jump
  -- ============================================
  {
    "folke/flash.nvim",
    event = "VeryLazy",
    config = function()
      require("config.flash")
    end,
  },

  -- ============================================
  -- SPECTRE - project-wide find & replace
  -- ============================================
  {
    "nvim-pack/nvim-spectre",
    dependencies = { "nvim-lua/plenary.nvim" },
    config = function()
      require("config.spectre")
    end,
  },

  -- ============================================
  -- COLORIZER - show colors inline
  -- ============================================
  {
    "NvChad/nvim-colorizer.lua",
    event = "BufReadPost",
    config = function()
      require("config.colorizer")
    end,
  },

  -- ============================================
  -- UFO - better code folding
  -- ============================================
  {
    "kevinhwang91/nvim-ufo",
    dependencies = { "kevinhwang91/promise-async" },
    config = function()
      require("config.ufo")
    end,
  },

  -- ============================================
  -- NEOGIT + DIFFVIEW - full git UI
  -- ============================================
  {
    "NeogitOrg/neogit",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "sindrets/diffview.nvim",
      "nvim-telescope/telescope.nvim",
    },
    config = function()
      require("config.neogit")
    end,
  },
  {
    "sindrets/diffview.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
  },

  -- ============================================
  -- TRANSPARENT BACKGROUND
  -- ============================================
  {
    "xiyaowong/transparent.nvim",
    config = function()
      require("config.transparent")
    end,
  },

  -- ============================================
  -- AI CODE COMPLETION
  -- ============================================
  {
    "Exafunction/codeium.nvim",
    event = "InsertEnter",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "hrsh7th/nvim-cmp",
    },
    config = function()
      require("codeium").setup({
        enable_cmp_source = true,
        virtual_text = {
          enabled = true,
          manual = false,
        },
      })
      -- Run :Codeium Auth to authenticate interactively
    end,
  },
})
