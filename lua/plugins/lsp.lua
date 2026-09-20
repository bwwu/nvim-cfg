return {
  "neovim/nvim-lspconfig",
  dependencies = {
    "hrsh7th/cmp-nvim-lsp", -- Links LSP diagnostics to your autocomplete menu
  },
  config = function()
    -- 1. Grab modern capabilities (if using autocompletion)
    local capabilities = {}
    local has_cmp, cmp_lsp = pcall(require, "cmp_nvim_lsp")
    if has_cmp then
      capabilities = cmp_lsp.default_capabilities()
    end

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
        { name = 'nvim-lspconfig' },
      })
    })

    -- 2. Configure rust_analyzer using the native vim.lsp.config API
    vim.lsp.config("rust_analyzer", {
      capabilities = capabilities,
      settings = {
        ["rust-analyzer"] = {
          check = {
            command = "clippy", -- Swaps standard cargo check for clippy
          },
        },
      },
    })

    -- 3. Globally enable the language server
    -- (This tells Neovim to start monitoring and attaching it to files)
    vim.lsp.enable("rust_analyzer")

    -- 4. Set up global LSP Keybindings (runs natively when any LSP connects to a buffer)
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
