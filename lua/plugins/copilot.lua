-- lua/plugins/copilot.lua
-- GitHub Copilot: AI-powered code completion

return {
  "github/copilot.vim",
  event = "VeryLazy", -- Load after startup instead of only on InsertEnter
  config = function()
    -- Disable default tab mapping to avoid conflicts with nvim-cmp
    vim.g.copilot_no_tab_map = true
    vim.g.copilot_assume_mapped = true
    
    -- Add normal mode commands after plugin loads
    vim.keymap.set("n", "<leader>cp", function()
      vim.cmd("Copilot panel")
    end, { desc = "Copilot panel" })
    
    vim.keymap.set("n", "<leader>cs", function()
      vim.cmd("Copilot status")
    end, { desc = "Copilot status" })
    
    vim.keymap.set("n", "<leader>ce", function()
      vim.cmd("Copilot enable")
    end, { desc = "Enable Copilot" })
    
    vim.keymap.set("n", "<leader>cx", function()
      vim.cmd("Copilot disable")
    end, { desc = "Disable Copilot" })
  end,
}
