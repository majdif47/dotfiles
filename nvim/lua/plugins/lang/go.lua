return {
  {
    "ray-x/go.nvim",
    ft = { "go", "gomod", "gosum", "gowork", "gotmpl" },
    dependencies = {
      "ray-x/guihua.lua",
      "neovim/nvim-lspconfig",
      "nvim-treesitter/nvim-treesitter",
    },
    build = ':lua require("go.install").update_all_sync()',
    opts = {
      lsp_inlay_hints = { enable = true },
      lsp_codelens = true,
      diagnostic = { virtual_text = { spacing = 2, prefix = "■" } },
      icons = { breakpoint = "🧘", currentpos = "🏃" },
      dap_debug = true,
      dap_debug_keymap = true,
      luasnip = true,
    },
    config = function(_, opts)
      require("go").setup(opts)
      vim.api.nvim_create_autocmd("BufWritePre", {
        pattern = "*.go",
        callback = function() require("go.format").goimports() end,
      })
    end,
  },
}
