local cmp = require("cmp")
local luasnip = require("luasnip")

cmp.setup({
  snippet = {
    expand = function(args)
      luasnip.lsp_expand(args.body)
    end,
  },
  mapping = cmp.mapping.preset.insert({
    ["<C-Space>"] = cmp.mapping.complete(),

    ["<CR>"] = cmp.mapping.confirm({ select = true }),
    ["<Tab>"] = cmp.mapping(function(fallback)
      if cmp.visible() then
        cmp.select_next_item()
      else
        fallback()
      end
    end, { "i", "s" }),
    ["<S-Tab>"] = cmp.mapping(function(fallback)
      if cmp.visible() then
        cmp.select_prev_item()
      else
        fallback()
      end
    end, { "i", "s" }),
  }),
  sources = cmp.config.sources({
    { name = "codeium" },      -- ADD THIS LINE (Codeium first priority)
    { name = "nvim_lsp" },
    { name = "luasnip" },
    { name = "buffer" },
    { name = "path" },
  }),
  -- Codeium icon in completion menu
  formatting = {
    format = function(entry, vim_item)
      local icons = {
        codeium = "🤖",
        nvim_lsp = "💡",
        luasnip = "🔧",
        buffer = "📝",
        path = "📁",
      }
      vim_item.kind = string.format('%s %s', icons[entry.source.name] or '', vim_item.kind)
      return vim_item
    end
  },
})
