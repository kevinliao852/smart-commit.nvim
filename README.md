# lua-smart-commit

A Neovim plugin that uses [smart-commit](https://github.com/kevinliao852/smart-commit.nvim) to generate commit messages.

## Installation

Using [packer.nvim](https://github.com/wbthomason/packer.nvim):

```lua
use {
  'kevinliao852/smart-commit.nvim',
  run = 'pip install smart-commit' -- or otherwise install smart-commit
}
```

## Usage

The plugin provides a `:SmartCommitGenerate` command to generate a commit message.

You can also set up a keymap for it:

```lua
require('smart-commit').setup({
  keymap = {
    mode = 'n',
    lhs = '<leader>gc',
    rhs = ':SmartCommitGenerate<CR>',
    opts = { noremap = true, silent = true }
  }
})
```

Then, in a git commit buffer, press `<leader>gc` in normal mode to generate a commit message.

## Prerequisites

- [smart-commit](https://github.com/kevinliao852/smart-commit) needs to be installed and available in your `$PATH`.
