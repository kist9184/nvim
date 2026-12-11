-- Config and activation for Lua LSP (lua-language-server)

vim.lsp.config["lua-ls"] = {
  cmd = { "lua-language-server" },
  filetypes = { "lua" },
  root_markers = {
    ".emmyrc.json",
    ".luarc.json",
    ".luarc.jsonc",
    ".luacheckrc",
    ".stylua.toml",
    "stylua.toml",
    "selene.toml",
    "selene.yml",
    ".git"
  },
  diagnostics = {
    globals = { "vim" }
  }
}
