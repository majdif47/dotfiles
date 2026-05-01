return {
  {
    "mrcjkb/rustaceanvim",
    version = "^6",
    lazy = false,
    ft = { "rust" },
    init = function()
      vim.g.rustaceanvim = {
        tools = {},
        server = {
          on_attach = function(_, bufnr)
            vim.keymap.set("n", "<leader>cR", function() vim.cmd.RustLsp("codeAction") end, { buffer = bufnr, desc = "Rust Code Action" })
            vim.keymap.set("n", "<leader>dr", function() vim.cmd.RustLsp("debuggables") end, { buffer = bufnr, desc = "Rust Debuggables" })
            vim.keymap.set("n", "<leader>cE", function() vim.cmd.RustLsp("explainError") end, { buffer = bufnr, desc = "Explain Error" })
          end,
          default_settings = {
            ["rust-analyzer"] = {
              cargo = { allFeatures = true, loadOutDirsFromCheck = true, buildScripts = { enable = true } },
              checkOnSave = { enable = true, command = "clippy", extraArgs = { "--no-deps" } },
              diagnostics = { enable = true },
              procMacro = { enable = true },
              inlayHints = {
                bindingModeHints = { enable = false },
                chainingHints = { enable = true },
                closingBraceHints = { enable = true, minLines = 25 },
                closureReturnTypeHints = { enable = "never" },
                lifetimeElisionHints = { enable = "never", useParameterNames = false },
                parameterHints = { enable = true },
                reborrowHints = { enable = "never" },
                renderColons = true,
                typeHints = { enable = true, hideClosureInitialization = false, hideNamedConstructor = false },
              },
            },
          },
        },
        dap = {},
      }
    end,
  },
  -- crates.io versions in Cargo.toml
  {
    "saecki/crates.nvim",
    event = { "BufRead Cargo.toml" },
    opts = { completion = { cmp = { enabled = true } } },
  },
}
