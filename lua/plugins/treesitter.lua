-- lua/plugins/treesitter.lua
-- Treesitter: Better syntax highlighting and code understanding

return {
  "nvim-treesitter/nvim-treesitter",
  event = { "BufReadPost", "BufNewFile" }, -- Load when opening files
  build = ":TSUpdate", -- Auto-update parsers
  opts = {
    ensure_installed = {
      "lua", "vim", "vimdoc", -- Neovim essentials
      "javascript", "typescript", "tsx", -- Web development (jsx is included in tsx)
      "json", "yaml", "toml", "html", "css", -- Config and markup
      "python", "bash", -- Scripting (zsh parser doesn't exist, bash covers most shell syntax)
      "markdown", "markdown_inline", -- Documentation
      "gitcommit", "gitignore", -- Git (git_config and git_rebase don't exist)
      "dockerfile", "sql", -- DevOps and databases
    },
    highlight = { enable = true }, -- Better syntax highlighting
    indent = { enable = true }, -- Smart indentation
  },
  config = function(_, opts)
    require("nvim-treesitter.configs").setup(opts)
  end,
}
