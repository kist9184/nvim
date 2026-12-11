-- Custom keymaps
local keymap = vim.keymap.set
local s = { silent = true }
local builtin = require("telescope.builtin")

-- Leader key (space)
vim.g.mapleader = " "

-- No leader trigger in normal mode
keymap("n", "<space>", "<Nop>")

-- Move entire line(s) up and down while preserving indentation
keymap("n", "J", ":m .+1<CR>==")
keymap("n", "K", ":m .-2<CR>==")
keymap("v", "J", ":m '>+1<CR>gv=gv")
keymap("v", "K", ":m '<-2<CR>gv=gv")

-- Various package info aliases
keymap("ca", "LspInfo", "checkhealth vim.lsp")
keymap("ca", "PackInfo", "lua vim.pack.update(nil, { offline = true })")

-- Scroll up or down and center the cursor
keymap("n", "<C-d>", "<C-d>zz")
keymap("n", "<C-u>", "<C-u>zz")

-- Save current file
keymap("n", "<Leader>s", "<cmd>w!<CR>", s)

-- Quit
keymap("n", "<Leader>q", "<cmd>q<CR>", s)

-- Save and quit
keymap("n", "<Leader>w", "<cmd>wq!<CR>", s)

-- Open error message
keymap("n", "<Leader>e", "<cmd>lua vim.diagnostic.open_float()<CR>", s)

-- Go to definition
keymap("n", "grd", "<cmd>lua vim.lsp.buf.definition()<CR>", { noremap = true, silent = true })

-- Update plugins
keymap("n", "<Leader>ps", "<cmd>lua vim.pack.update()<CR>")

-- Open netrw
keymap("n", "<Leader>ex", "<cmd>Lexplore<CR>")

-- Open neogit
keymap("n", "<Leader>gg", "<cmd>Neogit<CR>")

-- Telescope find files
keymap("n", "<Leader>ff", builtin.find_files)

-- Telescope find string
keymap("n", "<Leader>fg", builtin.live_grep)

-- Telescope help tags
keymap("n", "<Leader>fh", builtin.help_tags)

-- Telescope list buffers
keymap("n", "<Leader>fb", builtin.buffers)
