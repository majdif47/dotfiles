return {
  -- mason: tool manager
  {
    "mason-org/mason.nvim",
    cmd = "Mason",
    keys = { { "<leader>cm", "<cmd>Mason<cr>", desc = "Mason" } },
    build = ":MasonUpdate",
    opts = {
      ui = {
        border = "rounded",
        icons = { package_installed = "✓", package_pending = "➜", package_uninstalled = "✗" },
      },
    },
  },

  -- mason ↔ lspconfig glue
  {
    "mason-org/mason-lspconfig.nvim",
    dependencies = { "mason-org/mason.nvim" },
    opts = {
      automatic_installation = true,
      ensure_installed = {
        "lua_ls", "ts_ls", "html", "cssls", "tailwindcss", "emmet_ls", "eslint",
        "gopls", "rust_analyzer", "jdtls", "pyright", "ruff", "marksman", "bashls",
        "jsonls", "yamlls", "dockerls", "prismals",
      },
    },
  },

  -- non-lsp tool installer (formatters / linters / debuggers)
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    dependencies = { "mason-org/mason.nvim" },
    opts = {
      ensure_installed = {
        "stylua", "shfmt", "shellcheck",
        "prettier", "prettierd",
        "gofumpt", "goimports", "golangci-lint", "delve",
        "rustfmt",
        "google-java-format", "java-debug-adapter", "java-test",
        "black", "isort", "debugpy",
        "markdownlint-cli2", "markdown-toc",
      },
      auto_update = false,
      run_on_start = true,
    },
  },

  -- LSP config
  {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
      "mason-org/mason.nvim",
      "mason-org/mason-lspconfig.nvim",
      { "j-hui/fidget.nvim", opts = { notification = { window = { winblend = 0 } } } },
    },
    config = function()
      -- diagnostics
      vim.diagnostic.config({
        severity_sort = true,
        float = { border = "rounded", source = "if_many" },
        underline = { severity = vim.diagnostic.severity.ERROR },
        signs = vim.g.have_nerd_font ~= false and {
          text = {
            [vim.diagnostic.severity.ERROR] = "󰅚 ",
            [vim.diagnostic.severity.WARN]  = "󰀪 ",
            [vim.diagnostic.severity.INFO]  = "󰋽 ",
            [vim.diagnostic.severity.HINT]  = "󰌶 ",
          },
        } or {},
        virtual_text = {
          source = "if_many",
          spacing = 2,
          format = function(diagnostic)
            return diagnostic.message
          end,
        },
      })

      -- on-attach: keymaps
      vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("lsp-attach", { clear = true }),
        callback = function(event)
          local map = function(keys, func, desc, mode)
            mode = mode or "n"
            vim.keymap.set(mode, keys, func, { buffer = event.buf, desc = "LSP: " .. desc })
          end
          map("grn", vim.lsp.buf.rename,         "Rename")
          map("gra", vim.lsp.buf.code_action,    "Code Action", { "n", "x" })
          map("<leader>cr", vim.lsp.buf.rename,      "Rename")
          -- <leader>ca is owned by actions-preview.nvim (floating diff preview)
          map("grr", "<cmd>Telescope lsp_references<cr>",      "References")
          map("gri", "<cmd>Telescope lsp_implementations<cr>", "Implementations")
          map("grd", "<cmd>Telescope lsp_definitions<cr>",     "Definitions")
          map("grD", vim.lsp.buf.declaration,                  "Declaration")
          map("gO",  "<cmd>Telescope lsp_document_symbols<cr>", "Document Symbols")
          map("grt", "<cmd>Telescope lsp_type_definitions<cr>", "Type Definition")
          map("K",   vim.lsp.buf.hover,                         "Hover Documentation")

          local client = vim.lsp.get_client_by_id(event.data.client_id)
          if client and client:supports_method("textDocument/inlayHint") then
            map("<leader>uh", function()
              vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = event.buf }), { bufnr = event.buf })
            end, "Toggle Inlay Hints")
          end
        end,
      })

      -- per-server overrides
      vim.lsp.config("lua_ls", {
        settings = {
          Lua = {
            workspace = { checkThirdParty = false },
            codeLens = { enable = true },
            completion = { callSnippet = "Replace" },
            doc = { privateName = { "^_" } },
            hint = {
              enable = true,
              setType = false,
              paramType = true,
              paramName = "Disable",
              semicolon = "Disable",
              arrayIndex = "Disable",
            },
          },
        },
      })

      vim.lsp.config("yamlls", {
        settings = {
          yaml = {
            keyOrdering = false,
            schemas = {
              ["https://json.schemastore.org/github-workflow.json"] = "/.github/workflows/*",
            },
          },
        },
      })

      vim.lsp.config("jsonls", {
        settings = {
          json = {
            validate = { enable = true },
          },
        },
      })

      vim.lsp.config("ruff", {
        commands = {
          RuffAutofix = { function() vim.lsp.buf.execute_command({ command = "ruff.applyAutofix" }) end, description = "Ruff: fix all" },
          RuffOrganizeImports = { function() vim.lsp.buf.execute_command({ command = "ruff.applyOrganizeImports" }) end, description = "Ruff: organize imports" },
        },
      })

      vim.lsp.config("pyright", {
        settings = {
          pyright = { disableOrganizeImports = true },
          python = {
            analysis = {
              ignore = { "*" },
              typeCheckingMode = "basic",
            },
          },
        },
      })
    end,
  },
}
