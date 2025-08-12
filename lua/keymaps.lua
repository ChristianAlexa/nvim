-- lua/keymaps.lua — your global keymaps live here
-- (Most action sounds are defined inside the player-one plugin config.)

-- Set space as leader key
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- File operations
vim.keymap.set("n", "<leader>w", "<cmd>w<cr>", { desc = "Save file" })
vim.keymap.set("n", "<C-s>", "<cmd>w<cr>", { desc = "Quick save" })
vim.keymap.set("n", "<leader>q", "<cmd>q<cr>", { desc = "Quit" })
vim.keymap.set("n", "<leader>Q", "<cmd>qa!<cr>", { desc = "Force quit all" })

-- Better window navigation
vim.keymap.set("n", "<C-h>", "<C-w>h", { desc = "Go to left window" })
vim.keymap.set("n", "<C-j>", "<C-w>j", { desc = "Go to lower window" })
vim.keymap.set("n", "<C-k>", "<C-w>k", { desc = "Go to upper window" })
vim.keymap.set("n", "<C-l>", "<C-w>l", { desc = "Go to right window" })

-- Clear search highlighting
vim.keymap.set("n", "<leader>/", "<cmd>nohlsearch<cr>", { desc = "Clear search highlighting" })
vim.keymap.set("n", "<Esc><Esc>", "<cmd>nohlsearch<cr>", { desc = "Clear search highlighting" })

-- Better indenting
vim.keymap.set("v", "<", "<gv", { desc = "Indent left and reselect" })
vim.keymap.set("v", ">", ">gv", { desc = "Indent right and reselect" })

-- Better paste in visual (doesn't replace register)
vim.keymap.set("v", "p", '"_dP', { desc = "Paste without yanking" })

-- Move lines up/down
vim.keymap.set("n", "<leader>j", "<cmd>m .+1<cr>==", { desc = "Move line down" })
vim.keymap.set("n", "<leader>k", "<cmd>m .-2<cr>==", { desc = "Move line up" })
vim.keymap.set("v", "<leader>j", ":m '>+1<cr>gv=gv", { desc = "Move selection down" })
vim.keymap.set("v", "<leader>k", ":m '<-2<cr>gv=gv", { desc = "Move selection up" })

-- Buffer navigation
vim.keymap.set("n", "<S-h>", "<cmd>bprevious<cr>", { desc = "Previous buffer" })
vim.keymap.set("n", "<S-l>", "<cmd>bnext<cr>", { desc = "Next buffer" })

-- Center screen after jumps
vim.keymap.set("n", "<C-d>", "<C-d>zz", { desc = "Page down and center" })
vim.keymap.set("n", "<C-u>", "<C-u>zz", { desc = "Page up and center" })

-- File explorer
vim.keymap.set("n", "<leader>e", "<cmd>Neotree toggle<cr>", { desc = "Toggle file explorer" })

-- Tab navigation (Barbar)
vim.keymap.set("n", "<Tab>", "<cmd>BufferNext<cr>", { desc = "Next tab" })
vim.keymap.set("n", "<S-Tab>", "<cmd>BufferPrevious<cr>", { desc = "Previous tab" })
vim.keymap.set("n", "<leader>x", "<cmd>BufferClose<cr>", { desc = "Close tab" })
vim.keymap.set("n", "<leader>X", "<cmd>BufferCloseAllButCurrent<cr>", { desc = "Close all other tabs" })

-- Go to specific tabs by number
vim.keymap.set("n", "<leader>1", "<cmd>BufferGoto 1<cr>", { desc = "Go to tab 1" })
vim.keymap.set("n", "<leader>2", "<cmd>BufferGoto 2<cr>", { desc = "Go to tab 2" })
vim.keymap.set("n", "<leader>3", "<cmd>BufferGoto 3<cr>", { desc = "Go to tab 3" })
vim.keymap.set("n", "<leader>4", "<cmd>BufferGoto 4<cr>", { desc = "Go to tab 4" })
vim.keymap.set("n", "<leader>5", "<cmd>BufferGoto 5<cr>", { desc = "Go to tab 5" })
vim.keymap.set("n", "<leader>6", "<cmd>BufferGoto 6<cr>", { desc = "Go to tab 6" })
vim.keymap.set("n", "<leader>7", "<cmd>BufferGoto 7<cr>", { desc = "Go to tab 7" })
vim.keymap.set("n", "<leader>8", "<cmd>BufferGoto 8<cr>", { desc = "Go to tab 8" })
vim.keymap.set("n", "<leader>9", "<cmd>BufferGoto 9<cr>", { desc = "Go to tab 9" })
vim.keymap.set("n", "<leader>0", "<cmd>BufferGoto 10<cr>", { desc = "Go to tab 10" })

-- Rearrange tabs
vim.keymap.set("n", "<leader>m>", "<cmd>BufferMoveNext<cr>", { desc = "Move tab right" })
vim.keymap.set("n", "<leader>m<", "<cmd>BufferMovePrevious<cr>", { desc = "Move tab left" })

-- Alternative with Alt key (if it works on your Mac)
vim.keymap.set("n", "<A-.>", "<cmd>BufferMoveNext<cr>", { desc = "Move tab right" })
vim.keymap.set("n", "<A-,>", "<cmd>BufferMovePrevious<cr>", { desc = "Move tab left" })

-- File searching (Telescope)
vim.keymap.set("n", "<leader>ff", "<cmd>Telescope find_files<cr>", { desc = "Find files" })
vim.keymap.set("n", "<leader>fg", "<cmd>Telescope live_grep<cr>", { desc = "Find text in files" })
vim.keymap.set("n", "<leader>fb", "<cmd>Telescope buffers<cr>", { desc = "Find buffers" })
vim.keymap.set("n", "<leader>fh", "<cmd>Telescope help_tags<cr>", { desc = "Find help" })
vim.keymap.set("n", "<leader>fr", "<cmd>Telescope oldfiles<cr>", { desc = "Find recent files" })
vim.keymap.set("n", "<leader>fc", "<cmd>Telescope colorscheme<cr>", { desc = "Change colorscheme" })

-- Theme switching
vim.keymap.set("n", "<leader>tg", "<cmd>colorscheme gruvbox<cr>", { desc = "Switch to Gruvbox theme" })
vim.keymap.set("n", "<leader>tc", "<cmd>colorscheme catppuccin<cr>", { desc = "Switch to Catppuccin theme" })

-- GitHub Copilot (Insert mode)
vim.keymap.set("i", "<C-g>", 'copilot#Accept("\\<CR>")', {
  expr = true,
  replace_keycodes = false,
  desc = "Accept Copilot suggestion"
})
vim.keymap.set("i", "<M-j>", "<Plug>(copilot-next)", { desc = "Next Copilot suggestion" })
vim.keymap.set("i", "<M-k>", "<Plug>(copilot-previous)", { desc = "Previous Copilot suggestion" })
vim.keymap.set("i", "<C-\\>", "<Plug>(copilot-suggest)", { desc = "Trigger Copilot" })
vim.keymap.set("i", "<C-]>", "<Plug>(copilot-dismiss)", { desc = "Dismiss Copilot" })
