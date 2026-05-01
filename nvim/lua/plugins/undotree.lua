return {
  {
    "jiaoshijie/undotree",
    dependencies = "nvim-lua/plenary.nvim",
    keys = {
      { "<leader>uu", function() require("undotree").toggle() end, desc = "Undo Tree" },
    },
    opts = {
      float_diff = true,
      layout = "left_bottom",  -- left_bottom | left_left_bottom | left_right_bottom
      position = "left",
      ignore_filetype = { "Undotree", "UndotreeDiff", "qf", "neo-tree", "TelescopePrompt" },
      window = { winblend = 0 },
      keymaps = {
        ["j"]     = "move_next",
        ["k"]     = "move_prev",
        ["gj"]    = "move2parent",
        ["J"]     = "move_change_next",
        ["K"]     = "move_change_prev",
        ["<cr>"]  = "action_enter",
        ["p"]     = "enter_diffbuf",
        ["q"]     = "quit",
      },
    },
  },
}
