-- Enable LSPs

require("lsp.clangd")
require("lsp.lua_ls")
require("lsp.pylsp")
require("lsp.neocmakelsp")
require("lsp.qmlls")
require("lsp.sqlls")

vim.lsp.enable({
  "clangd",
  "lua_ls",
  "pylsp",
  "neocmakelsp",
  "qmlls",
  "sqlls"
})
vim.diagnostic.config({ virtual_text = true})
