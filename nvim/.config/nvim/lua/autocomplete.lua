-- Defining coq_settings is what starts coq v2, so it must be set before loading
-- the plugin, even when empty.
vim.g.coq_settings = {}

-- https://github.com/ms-jpq/coq_nvim
-- Requires universal-ctags (from brew)
-- https://github.com/neovim/nvim-lspconfig/blob/master/doc/server_configurations.md
require "coq"

-- v2 dropped keymap.jump_to_mark in favour of neovim's built-in vim.snippet.
vim.keymap.set({ 'i', 's' }, '<c-?>', function()
  vim.snippet.jump(1)
end)

vim.lsp.config('gopls', {
  settings = {
    gopls =  {
      env = {
        GOOS="linux"
      }
    }
  }
})

vim.lsp.config('solargraph', {})
vim.lsp.config('bashls', {})
vim.lsp.config('clangd', {})

-- JS/TS/CSS/etc, requires npm install [-g] @biomejs/biome
-- Maybe use instead of neoformat + ESLint + Prettier in the future
-- TypeScript, requires `npm i -g typescript-language-server typescript`
-- It needs node 22+, and nvm can put an older one first in the PATH
local brew_bin = '/opt/homebrew/bin/'
local ts_cmd = { 'typescript-language-server', '--stdio' }
if vim.fn.executable(brew_bin .. ts_cmd[1]) == 1 then
  ts_cmd = { brew_bin .. 'node', brew_bin .. ts_cmd[1], '--stdio' }
end
vim.lsp.config('ts_ls', {
  filetypes = { "typescript", "typescriptreact", "typescript.tsx" },
  cmd = ts_cmd,
})

-- Linting engine for JavaScript / Typescript, requires `npm i -g vscode-langservers-extracted`
-- Try `mfussenegger/nvim-lint` instead if it doesn't work
local eslint_on_attach = vim.lsp.config.eslint.on_attach
vim.lsp.config('eslint', {
  on_attach = function(client, bufnr)
    eslint_on_attach(client, bufnr)
    vim.api.nvim_create_autocmd("BufWritePre", {
      buffer = bufnr,
      command = "LspEslintFixAll",
    })
  end,
})

-- HTML/CSS/JSON, requires npm i -g vscode-langservers-extracted
vim.lsp.config('html', {})

-- Enable LSPs
vim.lsp.enable({'gopls', 'solargraph', 'bashls', 'clangd', 'ts_ls', 'eslint', 'html'})

-- This will show the popup menu even if there's only one match (menuone),
-- prevent automatic selection (noselect) and prevent automatic text injection
-- into the current line (noinsert).
vim.o.completeopt = 'noinsert,menuone,noselect'

-- Suppress the annoying 'match x of y', 'The only match' and 'Pattern not found' messages
vim.o.shortmess = vim.o.shortmess .. 'c'

-- Use <TAB> and <S-Tab> for popup menu selection
vim.api.nvim_set_keymap('i', '<TAB>', 'pumvisible() ? "<C-n>" : "<TAB>"', { expr = true })
vim.api.nvim_set_keymap('i', '<S-Tab>', 'pumvisible() ? "<C-p>" : "<S-Tab>"', { expr = true })

-- Language server config
-- Required for operations modifying multiple buffers like rename.
vim.o.hidden = true

require("diaglist").init({
    -- optional settings
    -- below are defaults
    debug = false,

    -- increase for noisy servers
    debounce_ms = 150,
})

-- LSP keybindings, from https://vonheikemen.github.io/devlog/tools/neovim-lsp-client-guide/
vim.api.nvim_create_autocmd('LspAttach', {
  desc = 'LSP actions',
  callback = function(event)
    local bufmap = function(mode, lhs, rhs)
      local opts = {buffer = event.buf}
      vim.keymap.set(mode, lhs, rhs, opts)
    end

    -- You can find details of these function in the help page
    -- see for example, :help vim.lsp.buf.hover()

    -- Display documentation of the symbol under the cursor
    bufmap('n', 'K', '<cmd>lua vim.lsp.buf.hover()<cr>')

    -- Jump to the definition
    bufmap('n', 'gd', '<cmd>lua vim.lsp.buf.definition()<cr>')

    -- Jump to declaration
    bufmap('n', 'gD', '<cmd>lua vim.lsp.buf.declaration()<cr>')

    -- Implementations, type definition and references use nvim's defaults: gri, grt, grr

    -- Displays a function's signature information
    bufmap('n', '<C-k>', '<cmd>lua vim.lsp.buf.signature_help()<cr>')

    -- Renames all references to the symbol under the cursor
    bufmap('n', '<F2>', '<cmd>lua vim.lsp.buf.rename()<cr>')

    -- Format current file
    bufmap('n', '<F3>', '<cmd>lua vim.lsp.buf.format()<cr>')

    -- Selects a code action available at the current cursor position
    bufmap('n', '<F4>', '<cmd>lua vim.lsp.buf.code_action()<cr>')
  end
})
