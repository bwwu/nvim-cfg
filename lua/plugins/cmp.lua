return {
  "hrsh7th/nvim-cmp",
  event = "InsertEnter", -- Only load the plugin when you actually start typing!
  dependencies = {
    "hrsh7th/cmp-nvim-lsp", -- Tells cmp to read diagnostics from your LSP file
    "hrsh7th/cmp-buffer",   -- Allows cmp to suggest words found in your open file
    "hrsh7th/cmp-path",     -- Allows cmp to suggest filesystem paths (like ./src/)
  },
  config = function()
    local cmp = require("cmp")

    cmp.setup({
      -- Configure completion window behavior
      mapping = cmp.mapping.preset.insert({
        ["<C-b>"] = cmp.mapping.scroll_docs(-4),
        ["<C-f>"] = cmp.mapping.scroll_docs(4),
        ["<C-Space>"] = cmp.mapping.complete(), -- Manually trigger suggestions
        ["<C-e>"] = cmp.mapping.abort(),        -- Close menu
        ["<CR>"] = cmp.mapping.confirm({ select = true }), -- Accept item
      }),

      -- Define where completion items come from (in order of priority)
      sources = cmp.config.sources({
        { name = "nvim_lsp" }, -- LSP suggestions (like function signatures)
        { name = "buffer" },   -- Text inside current file
        { name = "path" },     -- File system path completions
      }),
    })
  end,
}
