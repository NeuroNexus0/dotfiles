local mason_lspconfig = require("mason-lspconfig")

-- Build capabilities with nvim-cmp integration
local capabilities = require("cmp_nvim_lsp").default_capabilities()

-- Known LSP servers (used to filter out formatters like stylua)
-- NOTE: gopls needs Go installed, rust_analyzer needs Rust installed.
-- Remove them from this list if you don't use those languages.
local lsp_servers = {
  lua_ls        = true,
  pyright       = true,
  ts_ls         = true,
  html          = true,
  cssls         = true,
  jsonls        = true,
  bashls        = true,
  clangd        = true,
  -- rust_analyzer = true, -- Uncomment if you have Rust installed
  -- gopls         = true, -- Uncomment if you have Go installed
}

-- Per-server settings overrides (using new vim.lsp.config API, nvim 0.11+)
vim.lsp.config("lua_ls", {
  settings = {
    Lua = {
      diagnostics = { globals = { "vim" } },
      workspace = {
        library = vim.api.nvim_get_runtime_file("", true),
        checkThirdParty = false,
      },
      telemetry = { enable = false },
    },
  },
})

vim.lsp.config("rust_analyzer", {
  settings = {
    ["rust-analyzer"] = {
      checkOnSave = { command = "clippy" },
    },
  },
})

vim.lsp.config("ts_ls", {
  settings = {
    typescript = { inlayHints = { includeInlayParameterNameHints = "all" } },
    javascript = { inlayHints = { includeInlayParameterNameHints = "all" } },
  },
})

-- Ensure all LSP servers are installed via mason
mason_lspconfig.setup({
  ensure_installed = vim.tbl_keys(lsp_servers),
  automatic_installation = true,
})

-- Enable each installed server (only real LSP servers, not formatters)
for _, server_name in ipairs(mason_lspconfig.get_installed_servers()) do
  if lsp_servers[server_name] then
    vim.lsp.enable(server_name)
  end
end

-- Apply shared capabilities to all servers
vim.lsp.config("*", { capabilities = capabilities })

