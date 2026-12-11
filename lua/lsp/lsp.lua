-- Enable LSPs

vim.lsp.enable({
  "clangd",
  "lua-ls",
  "python-lsp-server"
})
vim.diagnostic.config({ virtual_text = true})

