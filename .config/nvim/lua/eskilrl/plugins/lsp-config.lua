return {

  {
    "williamboman/mason.nvim",
    config = function()
      require("mason").setup({
        PATH = "skip", -- this stops Mason from messing with PATH
      })
    end,
  },

  {
    "williamboman/mason-lspconfig.nvim",
    config = function()
      require("mason-lspconfig").setup({
        automatic_installation = false,
        -- ensure_installed = { "lua_ls" }
      })
    end,
  },

  {
    "neovim/nvim-lspconfig",
    config = function()
      local capabilities = require('cmp_nvim_lsp').default_capabilities()
        capabilities.textDocument.completion.completionItem.snippetSupport = true

      local lspconfig = require("lspconfig")

      -- Global diagnostic settings
      vim.diagnostic.config({
        virtual_text = true, -- show inline text
        signs = true,    -- show in gutter
        update_in_insert = false,
        severity_sort = true,
      })

      -- Show diagnostics on hover
      --vim.o.updatetime = 250
      --vim.api.nvim_create_autocmd("CursorHold", {
      --  callback = function()
      --    vim.diagnostic.open_float(nil, { focusable = false })
      --  end,
      --})

      -- Config Lua LSP
      lspconfig.lua_ls.setup({
        capabilities = capabilities,
        cmd = { "lua-language-server" }, -- explicitly use system version
        settings = {
          Lua = {
            diagnostics = {
              globals = { "vim" },
            },
          },
        },
      })
      -- Config Rust LSP
      lspconfig.rust_analyzer.setup({
        capabilities = capabilities,
        cmd = { "rust-analyzer" },
        settings = {
          Lua = {
            diagnostics = {
              globals = { "vim" },
            },
          },
        },
      })

      -- Config nixd LSP
      require("lspconfig")["nixd"].setup({})

      -- Config typst LSP
      
      require("lspconfig")["tinymist"].setup({})


      vim.keymap.set("n", "K", vim.lsp.buf.hover, {})
      vim.keymap.set("n", "gd", vim.lsp.buf.definition, {})
      vim.keymap.set({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, {})
    end,
  },
}
