-- Bootstrap lazy.nvim, LazyVim, and your plugins
require("config.lazy")

-- Set tab width to 4 spaces
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true

-- Lazy.nvim plugin setup
require("lazy").setup({
  spec = {
    { "LazyVim/LazyVim", import = "lazyvim.plugins" },
    { import = "lazyvim.plugins.extras.lang.go" },
    { import = "plugins" },

    {
      "nvim-treesitter/nvim-treesitter",
      build = ":TSUpdate",
      config = function()
        require("nvim-treesitter.configs").setup({
          ensure_installed = { "go", "gomod", "gowork", "gosum" },
          highlight = { enable = true },
          indent = { enable = true },
        })
      end,
    },
  },
})

