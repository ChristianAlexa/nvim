-- Bootstrap lazy.nvim plugin manager
-- This code automatically installs lazy.nvim if it's not present
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable", -- latest stable release
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

-- Load configuration modules
require("options")  -- Neovim options and settings
require("keymaps")  -- Custom keybindings

-- Plugin specifications
require("lazy").setup({
  -- Color_schemes
  unpack(require("plugins.color_schemes")),

  -- Load individual plugin configurations
  require("plugins.telescope"), -- Telescope fuzzy finder
  require("plugins.lsp"), -- LSP configuration
  require("plugins.player_one"), -- Player One: Retro sound effects for editing actions
  require("plugins.treesitter"), -- Treesitter: syntax highlighting & folding
  require("plugins.neo_tree"), -- Neo-tree: file explorer
  require("plugins.barbar"), -- Barbar: buffer tabs
  require("plugins.which_key"), -- Which-key: keybinding helper
  require("plugins.cmp"), -- nvim-cmp completion
  require("plugins.gitsigns"), -- Git signs and hunk management
  require("plugins.comment"), -- Comment.nvim
  require("plugins.surround"), -- nvim-surround
  require("plugins.copilot"), -- GitHub Copilot
})