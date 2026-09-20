return {
  "nvim-treesitter/nvim-treesitter",
  build = ":TSUpdate",
  -- Note the singular '.config' below which tells lazy.nvim where to map opts
  main = "nvim-treesitter.config", 
  opts = {
    ensure_installed = { 
      "c", 
      "lua", 
      "vim", 
      "vimdoc", 
      "query", 
      "markdown", 
      "markdown_inline", 
      "rust",
      "ron",
      "toml"
    },
    sync_install = false,
    auto_install = true,
    highlight = {
      enable = true,
      additional_vim_regex_highlighting = false,
    },
    indent = { 
      enable = true 
    },
  },
}
