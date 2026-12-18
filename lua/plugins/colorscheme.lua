return {
  "sainnhe/gruvbox-material",
  lazy = false,
  priority = 1000, -- Forces Lazy to load the colorscheme before any other plugin
  config = function()
    -- Options must be set before the colorscheme is loaded
    vim.g.gruvbox_material_background = "medium" -- Variations: hard, medium, soft
    vim.g.gruvbox_material_foreground = "material" -- Variations: material, mix, original
    vim.g.gruvbox_material_enable_italic = true
    vim.g.gruvbox_material_better_performance = 1

    -- Activate the theme
    vim.cmd.colorscheme("gruvbox-material")
  end,
}
