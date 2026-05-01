return {
  {
    "aznhe21/actions-preview.nvim",
    keys = {
      {
        "<leader>ca",
        function() require("actions-preview").code_actions() end,
        mode = { "n", "x" },
        desc = "Code Action (preview)",
      },
    },
    opts = function()
      return {
        telescope = {
          sorting_strategy = "ascending",
          layout_strategy = "vertical",
          layout_config = {
            width = 0.7,
            height = 0.7,
            prompt_position = "top",
            preview_cutoff = 1,
            preview_height = function(_, _, max_lines) return max_lines - 12 end,
          },
        },
        diff = { ctxlen = 3 },
        highlight_command = require("actions-preview.highlight").delta(
          "delta --no-gitconfig --syntax-theme='Monokai Extended'"
        ),
      }
    end,
  },
}
