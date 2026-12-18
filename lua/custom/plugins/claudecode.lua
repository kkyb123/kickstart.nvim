-- Claude Code integration: https://github.com/coder/claudecode.nvim
-- Claude sees your current file/selection, and proposed edits open as Neovim diffs.
-- Run Claude inside Neovim with <leader>ac, or run `claude` in another terminal and type /ide.

vim.pack.add { 'https://github.com/coder/claudecode.nvim' }

require('claudecode').setup {
  terminal = {
    split_side = 'right',
    split_width_percentage = 0.4,
  },
}

local map = function(mode, lhs, rhs, desc) vim.keymap.set(mode, lhs, rhs, { desc = desc }) end

map('n', '<leader>ac', '<cmd>ClaudeCode<cr>', 'Toggle Claude')
map('n', '<leader>af', '<cmd>ClaudeCodeFocus<cr>', 'Focus Claude')
map('n', '<leader>ar', '<cmd>ClaudeCode --resume<cr>', 'Resume Claude session')
map('n', '<leader>aC', '<cmd>ClaudeCode --continue<cr>', 'Continue last Claude session')
map('n', '<leader>am', '<cmd>ClaudeCodeSelectModel<cr>', 'Select Claude model')
map('n', '<leader>ab', '<cmd>ClaudeCodeAdd %<cr>', 'Add current buffer to Claude')
map('v', '<leader>as', '<cmd>ClaudeCodeSend<cr>', 'Send selection to Claude')
map('n', '<leader>aa', '<cmd>ClaudeCodeDiffAccept<cr>', 'Accept Claude diff')
map('n', '<leader>ad', '<cmd>ClaudeCodeDiffDeny<cr>', 'Deny Claude diff')

local ok, wk = pcall(require, 'which-key')
if ok then wk.add { { '<leader>a', group = '[A]I / Claude Code', mode = { 'n', 'v' } } } end
