-- Set leader keys before loading lazy.nvim
vim.g.mapleader = " "
vim.g.maplocalleader = " "


-- Load basic configuration
require("config.options")
require("config.keymaps")

-- Bootstrap lazy.nvim
require("config.lazy")

-- Load LSP configuration after plugins are loaded
-- This needs to happen after lazy.nvim loads to ensure mason-lspconfig is ready
vim.defer_fn(function()
  require("config.lsp")
end, 100)
