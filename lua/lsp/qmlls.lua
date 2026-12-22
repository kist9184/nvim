-- QML lsp configuration

vim.lsp.config["qmlls"] = {
  cmd = { "/home/kist/qmlls" },
  filetypes = { "qml" },
  root_markers = { ".git" }
}
