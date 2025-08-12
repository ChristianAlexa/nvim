-- lua/options.lua — editor defaults & UX

-- UI & numbers
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.cursorline = true
vim.opt.signcolumn = "yes"
vim.opt.termguicolors = true
vim.opt.mouse = "a" -- Enable mouse support
vim.opt.scrolloff = 8 -- Keep 8 lines visible when scrolling
vim.opt.sidescrolloff = 8 -- Keep 8 columns visible when scrolling

-- Search
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- Tabs & indentation
vim.opt.expandtab = true
vim.opt.shiftwidth = 2
vim.opt.tabstop = 2
vim.opt.smartindent = true

-- Performance optimizations
vim.opt.updatetime = 200 -- Faster updates (was 300)
vim.opt.timeoutlen = 300 -- Faster which-key popup (was 500)
vim.opt.lazyredraw = true -- Don't redraw during macros
vim.opt.synmaxcol = 240 -- Don't highlight very long lines
vim.opt.swapfile = false -- Disable swap files for better performance

-- Splits
vim.opt.splitbelow = true
vim.opt.splitright = true

-- Undo & clipboard
vim.opt.undofile = true
vim.opt.clipboard = "unnamedplus"

-- Auto-save when leaving insert mode or buffer
vim.api.nvim_create_autocmd({"InsertLeave", "BufLeave"}, {
  pattern = "*",
  callback = function()
    if vim.bo.modified and vim.bo.buftype == "" then
      vim.cmd("silent! write")
    end
  end,
})

-- Built-in syntax highlighting (works even without Treesitter)
vim.cmd("syntax enable")
