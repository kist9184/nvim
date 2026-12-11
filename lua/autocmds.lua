-- Autocommands

local autocmd = vim.api.nvim_create_autocmd
local augroup = vim.api.nvim_create_augroup

-- Automatically attach lsp and activate autocompletion if lsp exists for language.
autocmd("LspAttach", {
  group = augroup("lsp_completion", { clear = true }),
  callback = function(args)
    local client_id = args.data.client_id
    if not client_id then
      return
    end

    local client = vim.lsp.get_client_by_id(client_id)
    if client and client:supports_method("textDocument/completion") then
      -- Enable lsp autocomplete for this client + buffer
      vim.lsp.completion.enable(true, client_id, args.buf, {
        autotrigger = true,
      })
    end
  end,
})

-- Netrw utilities
vim.api.nvim_create_autocmd("FileType", {
  pattern = "netrw",
  callback = function()
    local bs = { buffer = true, silent = true }
    local bsr = { buffer = true, remap = true, silent = true }
    -- Close netrw
    vim.keymap.set('n', '<C-c>', '<cmd>bd<CR>', bs)
    -- Improved file creation
    vim.keymap.set('n', '%', function()
      local dir = vim.b.netrw_curdir or vim.fn.expand('%:p:h')
      vim.ui.input({ prompt = 'Enter filename: ' }, function(input)
        if input and input ~= '' then
          local filepath = dir .. '/' .. input
          vim.cmd('!touch ' .. vim.fn.shellescape(filepath))
          vim.api.nvim_feedkeys('<C-l>', 'n', false)
        end
      end)
    end, { buffer = true, silent = true })
end
})

