require("nvim-treesitter.configs").setup({
  ensure_installed = {
    "lua", "vim", "vimdoc",
    "python", "javascript", "typescript", "tsx",
    "html", "css", "json", "yaml", "toml",
    "bash", "markdown", "markdown_inline",
    "c", "cpp", "rust" , "java",
  },
  highlight = {
    enable = true,
  },
  indent = {
    enable = true,
  },
})
