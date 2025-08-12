-- lua/plugins/cmp.lua
-- nvim-cmp: Smart code completion with multiple sources

return {
  "hrsh7th/nvim-cmp",
  event = "InsertEnter", -- Load only when entering insert mode
  dependencies = {
    "hrsh7th/cmp-nvim-lsp", -- LSP completions
    "hrsh7th/cmp-buffer", -- Words from current buffer
    "hrsh7th/cmp-path", -- File paths
    "L3MON4D3/LuaSnip", -- Snippet engine
    "saadparwaiz1/cmp_luasnip", -- Snippet completions
  },
  config = function()
    local cmp = require("cmp")
    local luasnip = require("luasnip")

    cmp.setup({
      snippet = {
        expand = function(args)
          luasnip.lsp_expand(args.body)
        end,
      },
      mapping = cmp.mapping.preset.insert({
        ["<C-b>"] = cmp.mapping.scroll_docs(-4), -- Scroll up in docs
        ["<C-f>"] = cmp.mapping.scroll_docs(4), -- Scroll down in docs
        ["<C-Space>"] = cmp.mapping.complete(), -- Trigger completion
        ["<C-e>"] = cmp.mapping.abort(), -- Close completion menu
        ["<CR>"] = cmp.mapping.confirm({ 
          behavior = cmp.ConfirmBehavior.Replace,
          select = true 
        }), -- Accept completion
        ["<Tab>"] = cmp.mapping(function(fallback)
          if cmp.visible() then
            cmp.select_next_item()
          elseif luasnip.expand_or_jumpable() then
            luasnip.expand_or_jump()
          else
            fallback()
          end
        end, { "i", "s" }),
        ["<S-Tab>"] = cmp.mapping(function(fallback)
          if cmp.visible() then
            cmp.select_prev_item()
          elseif luasnip.jumpable(-1) then
            luasnip.jump(-1)
          else
            fallback()
          end
        end, { "i", "s" }),
      }),
      sources = cmp.config.sources({
        { name = "nvim_lsp" }, -- Language server completions
        { name = "luasnip" }, -- Snippet completions
        { name = "buffer" }, -- Words from open buffers
        { name = "path" }, -- File and directory paths
      }),
    })
  end,
}
