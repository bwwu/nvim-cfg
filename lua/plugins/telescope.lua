return {
  "nvim-telescope/telescope.nvim",
  dependencies = { 
    "nvim-lua/plenary.nvim" 
  },
  keys = {
    -- Your existing file search shortcut
    { "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "Fuzzy Find Files" },
    
    -- NEW: Binds Space + f + w to search for a word interactively as you type
    { "<leader>fw", "<cmd>Telescope live_grep<cr>", desc = "Search Word in Project" },
    
    -- BONUS: Binds Space + f + c to search for the specific word currently under your cursor
    { "<leader>fc", "<cmd>Telescope grep_string<cr>", desc = "Search Word Under Cursor" },
  },
  opts = {
    defaults = {
      layout_strategy = "horizontal",
      layout_config = { width = 0.8 },
    },
  },
}
