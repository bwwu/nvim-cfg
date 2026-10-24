return {
  {
    "mrcjkb/rustaceanvim",
    version = "^9",
    lazy = false, -- rustaceanvim lazy-loads itself on Rust files
    init = function()
      -- rustaceanvim owns rust-analyzer; do NOT also enable it via lspconfig.
      -- Evaluated when the server starts, so cmp_nvim_lsp is loaded by then.
      vim.g.rustaceanvim = function()
        local has_cmp, cmp_lsp = pcall(require, "cmp_nvim_lsp")
        return {
          server = {
            -- Since v6 rustaceanvim no longer adds cmp capabilities itself
            capabilities = has_cmp and cmp_lsp.default_capabilities() or nil,
            on_attach = function(_, bufnr)
              vim.lsp.inlay_hint.enable(true, { bufnr = bufnr })
            end,
            default_settings = {
              ["rust-analyzer"] = {
                check = {
                  command = "clippy", -- Swaps standard cargo check for clippy
                },
                inlayHints = {
                  bindingModeHints = { enable = true },
                  chainingHints = { enable = true },
                  closingBraceHints = { enable = true },
                  parameterHints = { enable = true },
                  typeHints = { enable = true },
                },
              },
            },
          },
        }
      end
    end,
  },
}
