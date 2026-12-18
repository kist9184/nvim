-- Enable LSPs

require("lsp.clangd")
require("lsp.lua_ls")
require("lsp.pylsp")
require("lsp.neocmakelsp")
require("lsp.qmlls")

vim.lsp.enable({
  "clangd",
  "lua_ls",
  "pylsp",
  "neocmakelsp",
  "qmlls"
})
vim.diagnostic.config({ virtual_text = true})
