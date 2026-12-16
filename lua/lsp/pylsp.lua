-- Config and activation of python LSP (python-language-server)

vim.lsp.config["pylsp"] = {
  cmd = {"pylsp" },
  filetypes = { "python" },
  root_markers = {
    "pyproject.toml",
    "setup.py",
    "setup.cfg",
    "requirements.txt",
    "Pipfile",
    ".git"
  }
}
