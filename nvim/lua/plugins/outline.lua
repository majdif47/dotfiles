return {
  {
    "stevearc/aerial.nvim",
    cmd = { "AerialToggle", "AerialOpen", "AerialNavToggle" },
    keys = {
      { "<leader>o", "<cmd>AerialToggle right<cr>", desc = "Outline (Aerial)" },
      { "<leader>O", "<cmd>AerialNavToggle<cr>",    desc = "Outline floating nav" },
    },
    dependencies = {
      "nvim-treesitter/nvim-treesitter",
      "nvim-tree/nvim-web-devicons",
    },
    opts = {
      backends = { "lsp", "treesitter", "markdown", "man" },
      layout = {
        max_width = { 40, 0.3 },
        min_width = 30,
        default_direction = "right",
        placement = "edge",
        preserve_equality = false,
      },
      attach_mode = "global",
      show_guides = true,
      guides = {
        mid_item   = "├─",
        last_item  = "└─",
        nested_top = "│ ",
        whitespace = "  ",
      },
      icons = {},
      filter_kind = false, -- show every symbol kind
      highlight_on_hover = true,
      highlight_on_jump = 200,
      autojump = true,
      close_on_select = false,
      keymaps = {
        ["<CR>"] = "actions.jump",
        ["o"]    = "actions.jump",
        ["<C-v>"] = "actions.jump_vsplit",
        ["<C-s>"] = "actions.jump_split",
        ["q"]    = "actions.close",
        ["{"]    = "actions.prev",
        ["}"]    = "actions.next",
      },
    },
  },
}
