-- AI assistant config

-- copilot config
-- Copilot needs node 22+, and nvm can put an older one first in the PATH
local brew_node = '/opt/homebrew/bin/node'

require('copilot').setup({
  copilot_node_command = vim.fn.executable(brew_node) == 1 and brew_node or 'node',
  suggestion = {
    enabled = true,
    auto_trigger = true,
    hide_during_completion = false,
    debounce = 0,
    trigger_on_accept = true,
    keymap = {
      accept = "<C-f>",
    },
  },
})
