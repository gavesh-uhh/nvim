return {
  "neovim/nvim-lspconfig",
  event = { "BufReadPre", "BufNewFile" },
  dependencies = {
    "hrsh7th/cmp-nvim-lsp",
    { "antosha417/nvim-lsp-file-operations", config = true },
    { "folke/neodev.nvim",                   opts = {} },
    { "folke/trouble.nvim",                  opts = { use_diagnostic_signs = true } },
  },
  config = function()
    local lspconfig = require("lspconfig")
    local cmp_nvim_lsp = require("cmp_nvim_lsp")

    -- DISABLE AUTOSAVE
    vim.api.nvim_create_autocmd("LspAttach", {
      callback = function(args)
        local client = vim.lsp.get_client_by_id(args.data.client_id)
        if client and (client.name == "ts_ls" or client.name == "denols") then
          client.server_capabilities.documentFormattingProvider = false
          client.server_capabilities.documentRangeFormattingProvider = false
          -- Also disable formatexpr
          vim.bo[args.buf].formatexpr = nil
        end
      end,
    })

    -- ============================================================================
    -- LSP ON_ATTACH FUNCTION
    -- ============================================================================
    local on_attach = function(client, bufnr)
      local opts = { buffer = bufnr, remap = false }
      local keymap = vim.keymap

      -- COMPLETELY disable formatting for TypeScript and Deno servers
      if client.name == "ts_ls" or client.name == "denols" then
        client.server_capabilities.documentFormattingProvider = false
        client.server_capabilities.documentRangeFormattingProvider = false
      end

      -- LSP keymaps
      keymap.set("n", "gd", require("telescope.builtin").lsp_definitions, opts)
      keymap.set("n", "gr", require("telescope.builtin").lsp_references, opts)
      keymap.set("n", "gI", require("telescope.builtin").lsp_implementations, opts)
      keymap.set("n", "D", require("telescope.builtin").lsp_type_definitions, opts)
      keymap.set("n", "ds", require("telescope.builtin").lsp_document_symbols, opts)
      keymap.set("n", "ws", require("telescope.builtin").lsp_dynamic_workspace_symbols, opts)
      keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
      keymap.set({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, opts)
      keymap.set("n", "K", vim.lsp.buf.hover, opts)
      keymap.set("n", "gD", vim.lsp.buf.declaration, opts)
      keymap.set("n", "<leader>rs", ":LspRestart<CR>", opts)

      -- Format on save ONLY for servers that are NOT ts_ls or denols
      if client.server_capabilities.documentFormattingProvider
          and client.name ~= "ts_ls"
          and client.name ~= "denols" then
        vim.api.nvim_create_autocmd("BufWritePre", {
          buffer = bufnr,
          callback = function()
            vim.lsp.buf.format({ async = false })
          end,
        })
      end

      -- Document highlight
      if client.server_capabilities.documentHighlightProvider then
        local highlight_augroup = vim.api.nvim_create_augroup("LspHighlight_" .. bufnr, { clear = true })
        vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI" }, {
          group = highlight_augroup,
          buffer = bufnr,
          callback = vim.lsp.buf.document_highlight,
        })
        vim.api.nvim_create_autocmd({ "CursorMoved", "CursorMovedI" }, {
          group = highlight_augroup,
          buffer = bufnr,
          callback = vim.lsp.buf.clear_references,
        })
      end

      -- Signature help
      if client.server_capabilities.signatureHelpProvider then
        keymap.set("i", "<C-k>", vim.lsp.buf.signature_help, opts)
      end
    end

    -- ============================================================================
    -- LSP CAPABILITIES
    -- ============================================================================
    local capabilities = cmp_nvim_lsp.default_capabilities()
    capabilities.textDocument.completion.completionItem.snippetSupport = true
    capabilities.textDocument.completion.completionItem.resolveSupport = {
      properties = {
        "documentation",
        "detail",
        "additionalTextEdits",
      },
    }

    -- ============================================================================
    -- DIAGNOSTIC SIGNS
    -- ============================================================================
    local signs = { Error = " ", Warn = " ", Hint = "󰠠 ", Info = " " }
    for type, icon in pairs(signs) do
      local hl = "DiagnosticSign" .. type
      vim.fn.sign_define(hl, { text = icon, texthl = hl, numhl = "" })
    end

    -- ============================================================================
    -- DIAGNOSTIC CONFIGURATION
    -- ============================================================================
    vim.diagnostic.config({
      virtual_text = {
        prefix = "●",
        spacing = 4,
      },
      signs = {
        active = signs,
      },
      underline = true,
      update_in_insert = false,
      severity_sort = true,
      float = {
        border = "rounded",
        source = "always",
        header = "",
        prefix = "",
      },
    })

    -- Hover borders
    vim.lsp.handlers["textDocument/hover"] = vim.lsp.with(vim.lsp.handlers.hover, {
      border = "rounded",
    })

    vim.lsp.handlers["textDocument/signatureHelp"] = vim.lsp.with(vim.lsp.handlers.signature_help, {
      border = "rounded",
    })

    -- ============================================================================
    -- MASON LSP CONFIGURATION
    -- ============================================================================
    require("mason-lspconfig").setup({
      ensure_installed = {
        "lua_ls",
        "ts_ls",
        "denols",
        "eslint",
        "rust_analyzer",
        "pyright",
        "clangd",
        "jsonls",
        "yamlls",
        "cssls",
        "html",
        "emmet_ls",
        "tailwindcss",
        "svelte",
        "astro",
        "prismals",
        "graphql",
      },
      handlers = {
        function(server_name)
          lspconfig[server_name].setup({
            on_attach = on_attach,
            capabilities = capabilities,
          })
        end,
      },
    })

    -- ============================================================================
    -- SPECIFIC LSP SERVER CONFIGURATIONS
    -- ============================================================================

    -- Lua LSP
    lspconfig.lua_ls.setup({
      on_attach = on_attach,
      capabilities = capabilities,
      settings = {
        Lua = {
          diagnostics = {
            globals = { "vim" },
          },
          workspace = {
            library = {
              [vim.fn.expand("$VIMRUNTIME/lua")] = true,
              [vim.fn.stdpath("config") .. "/lua"] = true,
            },
            checkThirdParty = false,
          },
          telemetry = {
            enable = false,
          },
        },
      },
    })

    -- TypeScript/JavaScript LSP - FORMATTING COMPLETELY DISABLED
    lspconfig.ts_ls.setup({
      on_attach = on_attach,
      capabilities = capabilities,
      root_dir = function(filename)
        local denoRootDir = lspconfig.util.root_pattern("deno.json", "deno.jsonc")(filename)
        if denoRootDir then
          return nil
        end
        return lspconfig.util.root_pattern("package.json", "tsconfig.json", "jsconfig.json")(filename)
      end,
      single_file_support = false,
      settings = {
        typescript = {
          format = {
            enable = false,
          },
          inlayHints = {
            includeInlayParameterNameHints = "all",
            includeInlayParameterNameHintsWhenArgumentMatchesName = false,
            includeInlayFunctionParameterTypeHints = true,
            includeInlayVariableTypeHints = true,
            includeInlayPropertyDeclarationTypeHints = true,
            includeInlayFunctionLikeReturnTypeHints = true,
            includeInlayEnumMemberValueHints = true,
          },
        },
        javascript = {
          format = {
            enable = false,
          },
          inlayHints = {
            includeInlayParameterNameHints = "all",
            includeInlayParameterNameHintsWhenArgumentMatchesName = false,
            includeInlayFunctionParameterTypeHints = true,
            includeInlayVariableTypeHints = true,
            includeInlayPropertyDeclarationTypeHints = true,
            includeInlayFunctionLikeReturnTypeHints = true,
            includeInlayEnumMemberValueHints = true,
          },
        },
      },
    })

    -- Deno LSP - FORMATTING COMPLETELY DISABLED
    lspconfig.denols.setup({
      on_attach = on_attach,
      capabilities = capabilities,
      root_dir = lspconfig.util.root_pattern("deno.json", "deno.jsonc"),
      init_options = {
        enable = true,
        lint = true,
        unstable = true,
        suggest = {
          imports = {
            hosts = {
              ["https://deno.land"] = true,
              ["https://cdn.nest.land"] = true,
              ["https://crux.land"] = true,
            },
          },
        },
      },
    })

    -- ESLint LSP
    lspconfig.eslint.setup({
      on_attach = function(client, bufnr)
        on_attach(client, bufnr)
        vim.api.nvim_create_autocmd("BufWritePre", {
          buffer = bufnr,
          command = "EslintFixAll",
        })
      end,
      capabilities = capabilities,
      settings = {
        workingDirectory = { mode = "auto" },
      },
    })

    -- Rust LSP
    lspconfig.rust_analyzer.setup({
      on_attach = on_attach,
      capabilities = capabilities,
      settings = {
        ["rust-analyzer"] = {
          cargo = {
            allFeatures = true,
          },
          checkOnSave = {
            command = "clippy",
          },
        },
      },
    })

    -- Python LSP
    lspconfig.pyright.setup({
      on_attach = on_attach,
      capabilities = capabilities,
      settings = {
        python = {
          analysis = {
            typeCheckingMode = "basic",
            autoSearchPaths = true,
            useLibraryCodeForTypes = true,
          },
        },
      },
    })

    -- C/C++ LSP
    lspconfig.clangd.setup({
      on_attach = on_attach,
      capabilities = capabilities,
      cmd = {
        "clangd",
        "--background-index",
        "--clang-tidy",
        "--header-insertion=iwyu",
        "--completion-style=detailed",
        "--function-arg-placeholders",
      },
    })

    -- JSON LSP
    lspconfig.jsonls.setup({
      on_attach = on_attach,
      capabilities = capabilities,
    })

    -- YAML LSP
    lspconfig.yamlls.setup({
      on_attach = on_attach,
      capabilities = capabilities,
      settings = {
        yaml = {
          schemas = {
            ["https://json.schemastore.org/github-workflow.json"] = "/.github/workflows/*",
            ["https://raw.githubusercontent.com/compose-spec/compose-spec/master/schema/compose-spec.json"] =
            "docker-compose*.yml",
          },
        },
      },
    })

    -- CSS LSP
    lspconfig.cssls.setup({
      on_attach = on_attach,
      capabilities = capabilities,
    })

    -- HTML LSP
    lspconfig.html.setup({
      on_attach = on_attach,
      capabilities = capabilities,
    })

    -- Emmet LSP
    lspconfig.emmet_ls.setup({
      on_attach = on_attach,
      capabilities = capabilities,
      filetypes = {
        "html",
        "css",
        "scss",
        "sass",
        "less",
        "javascript",
        "javascriptreact",
        "typescript",
        "typescriptreact",
      },
    })

    -- Tailwind CSS LSP
    lspconfig.tailwindcss.setup({
      on_attach = on_attach,
      capabilities = capabilities,
    })

    -- Svelte LSP
    lspconfig.svelte.setup({
      on_attach = on_attach,
      capabilities = capabilities,
    })

    -- Astro LSP
    lspconfig.astro.setup({
      on_attach = on_attach,
      capabilities = capabilities,
    })

    -- Prisma LSP
    lspconfig.prismals.setup({
      on_attach = on_attach,
      capabilities = capabilities,
    })

    -- GraphQL LSP
    lspconfig.graphql.setup({
      on_attach = on_attach,
      capabilities = capabilities,
    })
  end,
}
