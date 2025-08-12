-- lua/plugins/which_key.lua
-- Which-key: Shows available keybindings in a popup

return {
  "folke/which-key.nvim",
  event = "VeryLazy", -- Load after startup
  opts = {
    delay = 300, -- Show popup after 300ms (faster than before)
  },
  config = function(_, opts)
    local wk = require("which-key")
    wk.setup(opts)

    -- Organize keybindings into logical groups
    wk.add({
      { "<leader>f", group = "Find (Telescope)" },
      { "<leader>ff", desc = "Find files" },
      { "<leader>fg", desc = "Find text in files" },
      { "<leader>fb", desc = "Find buffers" },
      { "<leader>fh", desc = "Find help" },
      { "<leader>fr", desc = "Find recent files" },
      { "<leader>fc", desc = "Change colorscheme" },
      { "<leader>g", group = "Git" },
      { "<leader>gs", desc = "Stage change" },
      { "<leader>gr", desc = "Reset change" },
      { "<leader>gp", desc = "Preview change" },
      { "<leader>gb", desc = "Show git blame" },
      { "<leader>m", group = "Move tabs" },
      { "<leader>m>", desc = "Move tab right" },
      { "<leader>m<", desc = "Move tab left" },
      { "<leader>t", group = "Themes" },
      { "<leader>tg", desc = "Switch to Gruvbox theme" },
      { "<leader>tc", desc = "Switch to Catppuccin theme" },
      { "<leader>c", group = "Code (LSP)" },
      { "<leader>ca", desc = "Code actions" },
      { "<leader>cd", desc = "Show diagnostics" },
      { "<leader>cf", desc = "Format code" },
      { "<leader>r", group = "Refactor" },
      { "<leader>rn", desc = "Rename symbol" },
    })
  end,
}
