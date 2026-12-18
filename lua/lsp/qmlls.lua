-- QML lsp configuration

vim.lsp.config["qmlls"] = {
  cmd = { "qmlls" },
  filetypes = { "qml" },
  root_markers = { ".git" }
}
