-- Config and activation for C++ LSP (clangd)

vim.lsp.config["clangd"] = {
  cmd = { "clangd",  "--query-driver=/usr/bin/c++" },
  filetypes = {
    "cpp",
    "c",
    "objc",
    "objcpp",
    "cuda"
  },
  root_markers = {
    ".clangd",
    ".clang-tidy",
    ".clang-format",
    "compile_commands.json",
    "compile_flags.json",
    "configure.ac",
    ".git"
  }
}
