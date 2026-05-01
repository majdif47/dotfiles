return {
  {
    "ThePrimeagen/refactoring.nvim",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-treesitter/nvim-treesitter",
      "lewis6991/async.nvim",
    },
    keys = {
      -- Picker menu of all available refactor actions (uses vim.ui.select)
      {
        "<leader>cR",
        function() require("refactoring").select_refactor() end,
        mode = { "n", "x" },
        desc = "Refactor menu",
      },
      -- Quick extracts (work in visual mode on a selection)
      { "<leader>re", function() require("refactoring").refactor("Extract Function") end,         mode = "x", desc = "Extract Function" },
      { "<leader>rf", function() require("refactoring").refactor("Extract Function To File") end, mode = "x", desc = "Extract Function → File" },
      { "<leader>rv", function() require("refactoring").refactor("Extract Variable") end,         mode = "x", desc = "Extract Variable" },
      { "<leader>ri", function() require("refactoring").refactor("Inline Variable") end,          mode = { "n", "x" }, desc = "Inline Variable" },
      { "<leader>rb", function() require("refactoring").refactor("Extract Block") end,            desc = "Extract Block" },
      { "<leader>rB", function() require("refactoring").refactor("Extract Block To File") end,    desc = "Extract Block → File" },
      -- Debug helpers (insert print statements, cleanup all of them)
      { "<leader>rp", function() require("refactoring").debug.printf({ below = false }) end,       desc = "Debug printf" },
      { "<leader>rP", function() require("refactoring").debug.print_var() end, mode = { "x", "n" }, desc = "Debug print var" },
      { "<leader>rc", function() require("refactoring").debug.cleanup({}) end,                     desc = "Debug cleanup" },
    },
    opts = {
      prompt_func_return_type = {
        go = true, java = true, cpp = true, c = true, h = true, hpp = true, cxx = true,
      },
      prompt_func_param_type = {
        go = true, java = true, cpp = true, c = true, h = true, hpp = true, cxx = true,
      },
      printf_statements = {},
      print_var_statements = {},
    },
    config = function(_, opts)
      require("refactoring").setup(opts)
    end,
  },
}
