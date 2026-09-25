return {
  {
    "mrcjkb/rustaceanvim",
    version = "^5",
    lazy = false,
    config = function()
      -- Global settings for rust-analyzer configuration
      vim.g.rustaceanvim = {
        server = {
          default_settings = {
            ["rust-analyzer"] = {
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

      -- Global event listener to force inlay hints on every buffer connection
      vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("UserLspConfig", {}),
        callback = function(args)
          local client = vim.lsp.get_client_by_id(args.data.client_id)
          -- Only toggle if the server supports it and Neovim is v0.10+
          if client and client.supports_method("textDocument/inlayHint") then
            if vim.lsp.inlay_hint then
              -- Delay slightly to ensure rust-analyzer has finished parsing the file layout
              vim.defer_fn(function()
                vim.lsp.inlay_hint.enable(true, { bufnr = args.buf })
              end, 100)
            end
          end
        end,
      })
    end,
  },
}
