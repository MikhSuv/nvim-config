# Neovim Configuration

A modern Neovim configuration built on LazyVim, featuring a clean interface, language server support, and productivity enhancements.

## Features

- 🚀 Fast startup with Lazy.nvim package manager
- 🎨 Tokyo Night color scheme with transparent background
- 🤖 LSP support for multiple languages
- 📝 Auto-completion with nvim-cmp
- 🔍 File navigation with Telescope
- 💾 Auto-save functionality
- 🛠️ Built-in formatting for multiple languages
- 📊 Git integration
- 💬 Easy commenting

## Prerequisites

- [Neovim](https://neovim.io/) (v0.9+ recommended)
- Git
- A Nerd Font (optional but recommended for icons)

## Installation
1. Backup your existing Neovim configuration (if any):
   ```bash
      mv ~/.config/nvim ~/.config/nvim.backup
   ```
2. 
Clone this repository:
```bash
git clone https://github.com/MikhSuv/nvim-config.git ~/.config/nvim
```
3.
Start Neovim and let Lazy.nvim install the plugins:
```bash
nvim
```
## Dependencies
Some plugins require external tools for full functionality:
### Language Servers & Formatters
Install via Mason:

1. Open Neovim: `nvim`
2. Run `:Mason` to open the Mason installer
3. Install required language servers and formatters:
   - Python: pyright, black, ruff

   - C/C++: clangd, clang-format

   - Rust: rust-analyzer

   - Lua: stylua

   - Web: prettier
### Utilities
   - [fzf](https://github.com/junegunn/fzf) - for better fuzzy finding in Telescope
   - Git - for version control integration
## Key Mappings
### Leader Key
The leader key is set to `,` (comma).
### General
   - `jk` - Escape from insert mode
   - `,<Space>` - Clear search highlights
   - `H` - Go to previous tab
   - `L` - Go to next tab
   - `gw` - Close current buffer
### File Operations
   - `,f` - Find files with Telescope
   - `,g` - Live grep with Telescope
### Code Formatting
   - `,fm` - Format current buffer (normal mode)
   - `,fm` - Format selection (visual mode)
### Git
   - `,gd` - Open diff view
### Comments
   - `,cc` - Toggle line comment
   - `,cb` - Toggle block comment
   - `,c` - Comment line (operator pending mode)
   - `,b` - Comment block (operator pending mode)

