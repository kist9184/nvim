-- Global neovim configuration options

local opt = vim.opt
-- Always show sign column
opt.signcolumn = "yes:1"
-- Enable colors
opt.termguicolors = true
-- Highlight previous search
opt.hlsearch = true
-- Incremental search
opt.incsearch = true
-- Ignore case in search
opt.ignorecase = true
-- Override ignorecase if search contains uppercase
opt.smartcase = true
-- Disable swap file
opt.swapfile = false
-- Enable auto indentation
opt.autoindent = true
-- Use spaces instead of tabs
opt.expandtab = true
-- Set tab width to 2 spaces
opt.tabstop = 4
-- Tab width when editing
opt.softtabstop = 4
-- Tab width for autoindent
opt.shiftwidth = 4
-- Round indent to multiple of shiftwidth
opt.shiftround = true
-- Show whitespace
opt.list = true
-- Show line numbers
opt.number = true
-- Show relative line numbers
opt.relativenumber = true
-- Highlight cursor line
opt.cursorline = true
-- Keep 8 lines above and below the cursor
opt.scrolloff = 8
-- Hide mode at bottom of screen
opt.showmode = false
-- Show effects of a command incrementally in the buffer
opt.inccommand = "nosplit"
-- Directory for undo file
opt.undodir = os.getenv("HOME") .. "/.config/nvim/undodir"
-- Enable persistent undo
opt.undofile = true
-- Use system clipboard
opt.clipboard = "unnamedplus"
-- Show command at bottom of screen
opt.showcmd = true
-- Use autocomplete
vim.o.autocomplete = true
-- Always show autocomplete
opt.completeopt = "menu,menuone,popup,noinsert"
-- Activate inline completion
vim.lsp.inline_completion.enable(true)
-- Use long listing view for netrw
vim.g.netrw_liststyle = 1
-- Sort files by size in netrw
vim.g.netrw_sort_by = "size"
