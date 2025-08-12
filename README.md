# Neovim Configuration

A minimal, modern Neovim setup with sound effects, dual color schemes, and essential IDE features.

## Features

- 🎨 **Dual Color schemes** - Gruvbox (default) and Catppuccin with easy switching
- 🔍 **Fuzzy Finding** - Telescope for fast file and text searching
- 🔊 **Sound Effects** - Subtle crystal-theme audio feedback via [player-one.nvim](https://github.com/jackplus-xyz/player-one.nvim)
- 📁 **File Explorer** - Neo-tree with toggle support
- 📑 **Tabs** - Numbered buffer tabs with Barbar
- 🌳 **Treesitter** - Modern syntax highlighting and code parsing
- ⚡ **Lazy.nvim** - Fast plugin management
- ⌨️ **Custom Keymaps** - Ergonomic keybindings with space as leader
- 🤖 **GitHub Copilot** - AI-powered code completion and suggestions
- 🔧 **LSP Support** - Language servers with auto-completion, diagnostics, and formatting

## File Structure

```
~/.config/nvim/
├── init.lua          # Main entry point, plugin setup, and bootstrap
├── lua/
│   ├── options.lua   # Neovim settings and options
│   ├── keymaps.lua   # Custom keybindings
│   └── plugins/      # Modular plugin configurations
│       ├── color_schemes.lua  # Gruvbox + Catppuccin themes
│       ├── telescope.lua      # Fuzzy finder
│       ├── lsp.lua           # Language server setup
│       ├── treesitter.lua    # Syntax highlighting
│       ├── neo_tree.lua      # File explorer
│       ├── barbar.lua        # Buffer tabs
│       ├── which_key.lua     # Keybinding helper
│       ├── cmp.lua           # Auto-completion
│       ├── gitsigns.lua      # Git integration
│       ├── player_one.lua    # Sound effects
│       ├── comment.lua       # Smart commenting
│       ├── surround.lua      # Text object manipulation
│       └── copilot.lua       # GitHub Copilot integration
└── README.md         # This file
```

## Key Features

### LSP (Language Server Protocol)
- **Auto-completion** - Intelligent code completion with nvim-cmp
- **Diagnostics** - Real-time error and warning detection
- **Go-to definition** - `gd` to jump to definitions
- **Find references** - `gr` to find all references
- **Hover documentation** - `K` for inline help
- **Code actions** - `<space>ca` for available code actions
- **Rename symbol** - `<space>rn` to rename variables/functions
- **Format code** - `<space>cf` to format current buffer
- **Show diagnostics** - `<space>cd` to view current line diagnostics

### GitHub Copilot Integration
- **AI-powered code completion** - Intelligent code suggestions as you type
- **Setup**: Run `:Copilot auth` to authenticate with GitHub
- **Accept suggestions**: `Ctrl+G`
- **Navigate suggestions**: `Alt+J/K` for next/previous
- **Commands**: `<space>cp` (panel), `<space>cs` (status), `<space>ce/cx` (enable/disable)

### Color schemes
- **Gruvbox** (default) - Warm, retro colorscheme
- **Catppuccin** - Modern, pastel colorscheme
- Switch anytime: `:colorscheme gruvbox` or `:colorscheme catppuccin`

### File Explorer
- **Neo-tree** - Modern file explorer with icons
- Toggle with `<space>e`
- Shows git status and file types

### Fuzzy Finding
- **Telescope** - Fast file and text searching with previews
- `<space>ff` - Find files by name
- `<space>fg` - Search text content across all files
- `<space>fb` - Find among open buffers
- `<space>fr` - Access recently opened files
- `<space>fc` - Browse and preview color schemes

### Tabs
- **Barbar** - Modern tab-like buffer management
- Navigate: `Tab/Shift+Tab` or `<space>1-9` to jump to specific tabs
- Close: `<space>x` (current), `<space>X` (all others)
- Move tabs: `<space>m>/m<` to rearrange

### Sound Effects
Subtle crystal-theme sounds for various actions:
- Yank, delete, paste operations
- File save operations  
- Undo/redo actions
- Volume set to 20%

### Essential Keymaps

#### File Operations
- `<space>w` - Save file
- `<space>q` - Quit
- `Ctrl+S` - Quick save
- `<space>Q` - Force quit all

#### Navigation
- `<space>e` - Toggle file explorer (Neo-tree)
- `Ctrl+hjkl` - Navigate between windows
- `Shift+hl` - Navigate between buffers
- `<space>j/k` - Move lines up/down
- `Esc Esc` - Clear search highlighting

#### Telescope (Fuzzy Finding)
- `<space>ff` - Find files
- `<space>fg` - Find text in files (live grep)
- `<space>fb` - Find buffers
- `<space>fr` - Find recent files
- `<space>fc` - Change colorscheme

#### Tabs (Barbar)
- `Tab/Shift+Tab` - Navigate tabs
- `<space>1-9` - Jump to tab by number
- `<space>x` - Close current tab
- `<space>X` - Close all other tabs
- `<space>m>/m<` - Move tab right/left

#### LSP (Language Server)
- `gd` - Go to definition
- `gr` - Find references
- `K` - Hover documentation
- `<space>ca` - Code actions
- `<space>rn` - Rename symbol
- `<space>cf` - Format code
- `<space>cd` - Show diagnostics
- `[d` / `]d` - Previous/Next diagnostic

#### GitHub Copilot
- `Ctrl+G` - Accept suggestion (insert mode)
- `Alt+J/K` - Navigate suggestions (insert mode)
- `<space>cp` - Copilot panel
- `<space>cs` - Copilot status

### Language Support
Treesitter parsers for:
- Lua, Vim, Neovim docs (vimdoc)
- JavaScript, TypeScript, TSX
- Python, Bash
- JSON, YAML, TOML, HTML, CSS
- Markdown (with inline support)
- Git (gitcommit, gitignore)
- Dockerfile, SQL

## Installation

### Prerequisites

**Required Dependencies:**

1. **Nerd Font** - For proper file/folder icons in neo-tree:
   - Download [JetBrainsMono Nerd Font](https://www.nerdfonts.com/font-downloads)
   - Install the font files
   - Configure your terminal:
     - **iTerm2**: Preferences → Profiles → Text → Font → "JetBrainsMono Nerd Font Regular"
     - **Terminal.app**: Preferences → Profiles → Text → Font → "JetBrainsMono Nerd Font Regular"

2. **Ripgrep** - For fast file searching with Telescope:
   ```bash
   # macOS with Homebrew:
   brew install ripgrep
   
   # Or download from: https://github.com/BurntSushi/ripgrep/releases
   ```

3. **GitHub Copilot Subscription** (Optional):
   - Individual: $10/month
   - Students: Free with GitHub Student Pack
   - Open source maintainers: Free

### Setup

1. Clone to your Neovim config directory:
```bash
git clone <your-repo-url> ~/.config/nvim
```

2. Start Neovim - lazy.nvim will automatically install all plugins:
```bash
nvim
```

3. Authenticate with GitHub Copilot (if you have a subscription):
```
:Copilot auth
```

4. Install language servers for your preferred languages:
```
:Mason
```

5. Enjoy the sounds! 🎵

## Notes

- **Color schemes**: Switch between themes with `:colorscheme gruvbox` or `:colorscheme catppuccin`
- **Sound effects**: Crystal theme at 20% volume for subtle feedback
- **File icons**: Require JetBrainsMono Nerd Font (see prerequisites above)
- **Copilot**: Requires GitHub Copilot subscription and authentication
- **LSP**: Language servers auto-install via Mason for common languages
- **Modular config**: Each plugin has its own file in `lua/plugins/` for easy maintenance
- All keymaps work in native Neovim (not VS Code + Neovim extension)