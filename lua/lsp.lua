-- Enable LSPs

require("lsp.clangd")
require("lsp.lua_ls")
require("lsp.pylsp")

vim.lsp.enable({
  "clangd",
  "lua_ls",
  "pylsp"
})
vim.diagnostic.config({ virtual_text = true})
