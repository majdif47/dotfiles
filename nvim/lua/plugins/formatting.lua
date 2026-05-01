return {
  -- format engine
  {
    "stevearc/conform.nvim",
    event = { "BufWritePre" },
    cmd = { "ConformInfo" },
    keys = {
      { "<leader>cf", function() require("conform").format({ async = true, lsp_fallback = true }) end, mode = { "n", "v" }, desc = "Format" },
      { "<leader>uF", function()
          if vim.b.disable_autoformat or vim.g.disable_autoformat then
            vim.b.disable_autoformat = false
            vim.g.disable_autoformat = false
            vim.notify("Format on save: ON")
          else
            vim.b.disable_autoformat = true
            vim.g.disable_autoformat = true
            vim.notify("Format on save: OFF")
          end
        end, desc = "Toggle Format on Save" },
    },
    opts = {
      formatters_by_ft = {
        lua = { "stylua" },
        sh  = { "shfmt" },
        bash = { "shfmt" },
        zsh  = { "shfmt" },
        python = { "ruff_organize_imports", "ruff_format" },
        javascript = { "prettierd", "prettier", stop_after_first = true },
        typescript = { "prettierd", "prettier", stop_after_first = true },
        javascriptreact = { "prettierd", "prettier", stop_after_first = true },
        typescriptreact = { "prettierd", "prettier", stop_after_first = true },
        vue  = { "prettierd", "prettier", stop_after_first = true },
        css  = { "prettierd", "prettier", stop_after_first = true },
        scss = { "prettierd", "prettier", stop_after_first = true },
        html = { "prettierd", "prettier", stop_after_first = true },
        json = { "prettierd", "prettier", stop_after_first = true },
        jsonc = { "prettierd", "prettier", stop_after_first = true },
        yaml = { "prettierd", "prettier", stop_after_first = true },
        markdown = { "prettierd", "prettier", stop_after_first = true },
        go   = { "goimports", "gofumpt" },
        rust = { "rustfmt", lsp_format = "fallback" },
        java = { "google-java-format" },
        dart = { lsp_format = "prefer" },
      },
      format_on_save = function(bufnr)
        if vim.g.disable_autoformat or vim.b[bufnr].disable_autoformat then return end
        return { timeout_ms = 1000, lsp_format = "fallback" }
      end,
      formatters = {
        prettier = {
          options = { ft_parsers = { ["typescript.tsx"] = "typescript" } },
        },
      },
    },
  },

  -- linters
  {
    "mfussenegger/nvim-lint",
    event = { "BufReadPost", "BufNewFile", "BufWritePost" },
    config = function()
      local lint = require("lint")
      lint.linters_by_ft = {
        markdown = { "markdownlint-cli2" },
        sh = { "shellcheck" },
        bash = { "shellcheck" },
        zsh = { "shellcheck" },
        go = { "golangcilint" },
      }

      local group = vim.api.nvim_create_augroup("nvim-lint", { clear = true })
      vim.api.nvim_create_autocmd({ "BufWritePost", "BufReadPost", "InsertLeave" }, {
        group = group,
        callback = function() pcall(lint.try_lint) end,
      })
    end,
  },
}
