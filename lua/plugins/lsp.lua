-- lua/plugins/lsp.lua
-- LSP: Language server support for code intelligence

return {
  "neovim/nvim-lspconfig",
  event = { "BufReadPre", "BufNewFile" }, -- Load before reading files
  dependencies = {
    "williamboman/mason.nvim", -- LSP server installer
    "williamboman/mason-lspconfig.nvim", -- Bridge between Mason and lspconfig
  },
  config = function()
    require("mason").setup()
    require("mason-lspconfig").setup({
      ensure_installed = {
        "lua_ls", -- Lua
        "ts_ls", -- TypeScript/JavaScript
        "pyright", -- Python
        "jsonls", -- JSON
        "html", -- HTML
        "cssls", -- CSS
      }
    })

    local lspconfig = require("lspconfig")
    local capabilities = require("cmp_nvim_lsp").default_capabilities()

    -- Configure each language server
    lspconfig.lua_ls.setup({
      capabilities = capabilities,
      settings = {
        Lua = {
          diagnostics = { globals = { "vim" } }, -- Recognize 'vim' global
          workspace = { checkThirdParty = false },
          telemetry = { enable = false },
        }
      }
    })

    lspconfig.ts_ls.setup({ 
      capabilities = capabilities,
      on_attach = function(client, bufnr)
        -- Let prettier handle formatting instead of LSP
        client.server_capabilities.documentFormattingProvider = false
      end,
    })
    
    lspconfig.pyright.setup({ capabilities = capabilities })
    lspconfig.jsonls.setup({ capabilities = capabilities })
    lspconfig.html.setup({ capabilities = capabilities })
    lspconfig.cssls.setup({ capabilities = capabilities })

    -- Add LSP keybindings when a language server attaches
    vim.api.nvim_create_autocmd("LspAttach", {
      callback = function(event)
        local map = function(keys, func, desc)
          vim.keymap.set("n", keys, func, { buffer = event.buf, desc = desc })
        end

        map("gd", vim.lsp.buf.definition, "Go to definition")
        map("gr", vim.lsp.buf.references, "Go to references") 
        map("K", vim.lsp.buf.hover, "Show documentation")
        map("<leader>ca", vim.lsp.buf.code_action, "Code actions")
        map("<leader>rn", vim.lsp.buf.rename, "Rename symbol")
        map("<leader>cd", vim.diagnostic.open_float, "Show diagnostics")
        map("[d", vim.diagnostic.goto_prev, "Previous diagnostic")
        map("]d", vim.diagnostic.goto_next, "Next diagnostic")
        map("<leader>cf", function() vim.lsp.buf.format({ async = true }) end, "Format code")
      end,
    })
  end,
}
