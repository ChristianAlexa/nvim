-- lua/plugins/player_one.lua
-- Player One: Retro sound effects for editing actions

return {
  "jackplus-xyz/player-one.nvim",
  opts = {
    is_enabled = true,
    min_interval = 0.06,
    theme = "crystal", -- Sound theme: "chiptune", "crystal", "synth"
    master_volume = 0.2, -- Increased volume to 20% (was too quiet at 5%)
  },
  config = function(_, opts)
    local po = require("player-one")
    po.setup(opts)

    -- Safe wrapper to prevent errors if plugin fails
    local function sfx(spec)
      local ok, _ = pcall(function()
        if po and po.play then 
          po.play(spec) 
        end
      end)
      if not ok then
        vim.notify("Player One sound failed", vim.log.levels.DEBUG)
      end
    end

    -- Sound effects for different editing actions
    local sounds = {
      yank   = { wave_type = 2, base_freq = 880, env_decay = 0.06 },
      delete = { wave_type = 3, base_freq = 220, env_decay = 0.08 },
      change = { wave_type = 3, base_freq = 330, env_decay = 0.08 },
      paste  = { wave_type = 1, base_freq = 392, env_decay = 0.10 },
      save   = { wave_type = 1, base_freq = 494, env_decay = 0.12 },
      undo   = { wave_type = 2, base_freq = 349, env_decay = 0.08 },
      redo   = { wave_type = 2, base_freq = 415, env_decay = 0.08 },
    }

    -- Play sounds on file events
    vim.api.nvim_create_autocmd("TextYankPost", { 
      callback = function() 
        sfx(sounds.yank) 
      end 
    })
    vim.api.nvim_create_autocmd("BufWritePost", { 
      callback = function() 
        sfx(sounds.save) 
      end 
    })

    -- Add sounds to key mappings
    local function map_with_sound(key, sound)
      vim.keymap.set("n", key, function() 
        sfx(sound)
        return key 
      end, { noremap = true, expr = true })
    end
    
    map_with_sound("p", sounds.paste)
    map_with_sound("P", sounds.paste)
    map_with_sound("x", sounds.delete)
    map_with_sound("d", sounds.delete)
    map_with_sound("c", sounds.change)
    map_with_sound("u", sounds.undo)
    
    vim.keymap.set("n", "<C-r>", function() 
      sfx(sounds.redo)
      return "<C-r>" 
    end, { noremap = true, expr = true })
  end,
}
