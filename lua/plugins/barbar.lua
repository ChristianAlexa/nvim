-- lua/plugins/barbar.lua
-- Barbar: Modern tab-like buffer management with numbers

return {
  "romgrk/barbar.nvim",
  event = { "BufReadPost", "BufNewFile" }, -- Load when opening files
  dependencies = {
    "lewis6991/gitsigns.nvim", -- Git integration
    "nvim-tree/nvim-web-devicons", -- File type icons
  },
  opts = {
    icons = {
      buffer_index = true, -- Show tab numbers (1, 2, 3...)
      separator = { left = '▎', right = '' }, -- Tab separators
      modified = { button = '●' }, -- Modified file indicator
    },
  },
}
