-- lua/plugins/telescope.lua
-- Telescope: Powerful fuzzy finder for files, text, and more

return {
  "nvim-telescope/telescope.nvim",
  branch = "0.1.x",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-tree/nvim-web-devicons",
    { "nvim-telescope/telescope-fzf-native.nvim", build = "make" }, -- Faster sorting
  },
  opts = {
    defaults = {
      prompt_prefix = "🔍 ",
      file_ignore_patterns = { ".git/", "node_modules/", "*.lock" }, -- Skip these
      layout_config = {
        prompt_position = "top", -- Search box at top
        preview_width = 0.55, -- Preview pane size
      },
      sorting_strategy = "ascending", -- Results top-to-bottom
    },
    pickers = {
      find_files = {
        hidden = true, -- Include hidden files
        find_command = { "rg", "--files", "--hidden", "--glob", "!**/.git/*" },
      },
    },
  },
  config = function(_, opts)
    local telescope = require("telescope")
    telescope.setup(opts)
    pcall(telescope.load_extension, "fzf") -- Enable fast sorting if available
  end,
}
