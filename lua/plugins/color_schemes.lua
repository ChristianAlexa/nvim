-- lua/plugins/color_schemes.lua
-- Color_schemes: Catppuccin + Gruvbox

return {
  -- Gruvbox colorscheme
  {
    "ellisonleao/gruvbox.nvim",
    priority = 1000,
    lazy = false,
    config = function()
      require("gruvbox").setup({
        contrast = "", -- Options: "hard", "soft", or "" for normal
      })
      vim.cmd.colorscheme("gruvbox") -- Set as default theme
    end,
  },

  -- Catppuccin colorscheme  
  {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000,
    lazy = false,
    opts = {
      flavour = "mocha", -- Dark theme variant
      integrations = {
        treesitter = true,
        neotree = true,
        barbar = true,
      },
    },
  },
}
