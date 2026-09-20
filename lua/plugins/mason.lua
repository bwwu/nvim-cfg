return {
  {
    "williamboman/mason.nvim",
    opts = {
      ensure_installed = {
        -- Remove "ripgrep" from here!
        -- You can put things like "rust-analyzer" or "stylua" here later.
      },
    },
    config = function(_, opts)
      require("mason").setup(opts)
      
      local mr = require("mason-registry")
      for _, tool in ipairs(opts.ensure_installed) do
        local p = mr.get_package(tool)
        if not p:is_installed() then
          p:install()
        end
      end
    end,
  }
}
