-- lua/plugins/neo_tree.lua
-- Neo-tree: Modern file explorer

return {
  "nvim-neo-tree/neo-tree.nvim",
  branch = "v3.x",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-tree/nvim-web-devicons", -- File type icons
    "MunifTanjim/nui.nvim",
  },
  cmd = "Neotree", -- Load only when needed
  opts = {
    filesystem = {
      follow_current_file = { enabled = true }, -- Auto-focus current file
      hide_dotfiles = false, -- Show hidden files
      hide_gitignored = true, -- Hide files in .gitignore
    },
  },
}
