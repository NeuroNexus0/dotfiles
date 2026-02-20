local autopairs = require("nvim-autopairs")
local cmp_autopairs = require("nvim-autopairs.completion.cmp")
local cmp = require("cmp")

autopairs.setup({
  check_ts = true, -- Use treesitter to check for pairs
  ts_config = {
    lua = { "string" },        -- Don't add pairs in lua string nodes
    javascript = { "template_string" },
    java = false,              -- Don't check treesitter on java
  },
  disable_filetype = { "TelescopePrompt", "spectre_panel" },
  fast_wrap = {
    map = "<M-e>",             -- Alt+e to wrap word in brackets
    chars = { "{", "[", "(", '"', "'" },
    pattern = [=[[%'%"%>%]%)%}%,]]=],
    end_key = "$",
    keys = "qwertyuiopzxcvbnmasdfghjkl",
    check_comma = true,
    highlight = "PmenuSel",
    highlight_grey = "LineNr",
  },
})

-- Integrate autopairs with nvim-cmp (auto close on confirm)
cmp.event:on("confirm_done", cmp_autopairs.on_confirm_done())
