return {
  "neovim/nvim-lspconfig",
  dependencies = {
    "hrsh7th/cmp-nvim-lsp", -- Links LSP diagnostics to your autocomplete menu
  },
  config = function()
    -- Show clippy errors inline
    vim.diagnostic.config({
      virtual_text = {
        spacing = 4,
        prefix = "■",
      },
      severity_sort = true,
      update_in_insert = false,
    })

    -- Initialize nvim-cmp minimally so it registers the 'cmp' module
    local cmp = require("cmp")
    cmp.setup({
      mapping = cmp.mapping.preset.insert({
        ['<C-Space>'] = cmp.mapping.complete(),
        ['<CR>'] = cmp.mapping.confirm({ select = true }),
      }),
      sources = cmp.config.sources({
        { name = 'nvim_lsp' },
      })
    })

    -- rust-analyzer is started by rustaceanvim (see rust.lua), not here.

    -- Set up global LSP Keybindings (runs natively when any LSP connects to a buffer)
    vim.api.nvim_create_autocmd("LspAttach", {
      group = vim.api.nvim_create_augroup("UserLspConfig", {}),
      callback = function(ev)
        local opts = { buffer = ev.buf }
        
        -- Information and Navigation maps
        vim.keymap.set("n", "gD", vim.lsp.buf.declaration, opts)
        vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
        vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
        vim.keymap.set("n", "gi", vim.lsp.buf.implementation, opts)
        
        -- Code Actions & Quick refactoring
        vim.keymap.set("n", "<space>rn", vim.lsp.buf.rename, opts)
        vim.keymap.set({ "n", "v" }, "<space>ca", vim.lsp.buf.code_action, opts)
        vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
      end,
    })
  end,
}
