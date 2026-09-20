return {
  "nvim-neo-tree/neo-tree.nvim",
  branch = "v3.x",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-tree/nvim-web-devicons",
    "MunifTanjim/nui.nvim",
  },
  keys = {
    -- Change 'right' to 'left' or 'filesystem' in your keymap command
    { "<C-n>", "<cmd>Neotree toggle filesystem left<cr>", desc = "Toggle File Tree (Left)" },
  },
  opts = {
    window = {
      position = "left", -- Forces the tree window to always open on the left panel [1]
      width = 30,       -- Sets the width of the sidebar
    },
  },
}
