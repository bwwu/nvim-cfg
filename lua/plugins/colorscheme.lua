return {
  "catppuccin/nvim",
  name = "catppuccin",
  priority = 1000, -- Forces Lazy to load the colorscheme before any other plugin
  config = function()
    require("catppuccin").setup({
      flavour = "mocha", -- Variations: latte, frappe, macchiato, mocha
      transparent_background = false,
      integrations = {
        treesitter = true,    -- Enables high-fidelity color mapping
        native_lsp = { enabled = true }, -- Colors your inline Clippy errors perfectly
        cmp = true,           -- Colors your isolated autocomplete menu
      },
    })

    -- Activate the theme
    vim.cmd.colorscheme("catppuccin")
  end,
}
