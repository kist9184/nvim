-- Manage plugins using neovim's native plugin manager

vim.pack.add({
  -- Fuzzy finder/navigator
  { src = "https://github.com/nvim-telescope/telescope.nvim" },
  -- Dependency for telescope
  { src = "https://github.com/nvim-lua/plenary.nvim" },
  -- FZY style sorter for telescope
  { src = "https://github.com/nvim-telescope/telescope-fzy-native.nvim" },
  -- Show colors
  { src = "https://github.com/catgoose/nvim-colorizer.lua" },
  -- Status line
  { src = "https://github.com/nvim-lualine/lualine.nvim" },
  -- Highlight matching words and brackets
  { src = "https://github.com/ya2s/nvim-cursorline" },
  -- Nerd font icons
  { src = "https://github.com/nvim-tree/nvim-web-devicons" },
  -- Diff view for git
  { src = "https://github.com/sindrets/diffview.nvim" },
  -- LSP package manager
  { src = "https://github.com/mason-org/mason.nvim" },
  -- Git integration
  { src = "https://github.com/NeogitOrg/neogit" },
  -- Theme
  { src = "https://github.com/gryftir/gryffin", name = "gryffin" }
})

require("telescope").setup()
require("telescope").load_extension("fzy_native")
require("colorizer").setup();
require("lualine").setup()
require("nvim-cursorline").setup()
require("nvim-web-devicons").setup()
require("diffview").setup()
require("mason").setup()
require("neogit").setup()

vim.cmd.colorscheme("gryffin")
