-- lua/plugins/gitsigns.lua
-- Gitsigns: Git change indicators and hunk management

return {
  "lewis6991/gitsigns.nvim",
  event = { "BufReadPre", "BufNewFile" }, -- Load when reading files
  opts = {
    signs = {
      add = { text = "+" },
      change = { text = "~" },
      delete = { text = "_" },
    },
    on_attach = function(bufnr)
      local gs = package.loaded.gitsigns

      local function map(mode, l, r, opts)
        opts = opts or {}
        opts.buffer = bufnr
        vim.keymap.set(mode, l, r, opts)
      end

      -- Navigate between git changes
      map("n", "]c", function()
        if vim.wo.diff then return "]c" end
        vim.schedule(function() gs.next_hunk() end)
        return "<Ignore>"
      end, { expr = true, desc = "Next git change" })

      map("n", "[c", function()
        if vim.wo.diff then return "[c" end
        vim.schedule(function() gs.prev_hunk() end)
        return "<Ignore>"
      end, { expr = true, desc = "Previous git change" })

      -- Git actions for current change
      map("n", "<leader>gs", gs.stage_hunk, { desc = "Stage change" })
      map("n", "<leader>gr", gs.reset_hunk, { desc = "Reset change" })
      map("n", "<leader>gp", gs.preview_hunk, { desc = "Preview change" })
      map("n", "<leader>gb", gs.blame_line, { desc = "Show git blame" })
    end,
  },
}
