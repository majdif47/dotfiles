return {
  {
    "MagicDuck/grug-far.nvim",
    cmd = { "GrugFar", "GrugFarWithin" },
    keys = {
      {
        "<leader>sr",
        function() require("grug-far").open() end,
        mode = { "n" },
        desc = "Search & Replace (project)",
      },
      {
        "<leader>sR",
        function() require("grug-far").with_visual_selection() end,
        mode = { "x" },
        desc = "Search & Replace selection",
      },
      {
        "<leader>sw",
        function()
          require("grug-far").open({
            prefills = { search = vim.fn.expand("<cword>") },
          })
        end,
        desc = "Replace word under cursor",
      },
      {
        "<leader>sf",
        function()
          require("grug-far").open({
            prefills = { paths = vim.fn.expand("%") },
          })
        end,
        desc = "Search & Replace in file",
      },
    },
    opts = {
      headerMaxWidth = 80,
      keymaps = {
        replace          = { n = "<localleader>r" },
        qflist           = { n = "<localleader>q" },
        syncLocations    = { n = "<localleader>s" },
        syncLine         = { n = "<localleader>l" },
        close            = { n = "<localleader>c" },
        historyOpen      = { n = "<localleader>t" },
        historyAdd       = { n = "<localleader>a" },
        refresh          = { n = "<localleader>f" },
        openLocation     = { n = "<localleader>o" },
        gotoLocation     = { n = "<enter>" },
        pickHistoryEntry = { n = "<enter>" },
        abort            = { n = "<localleader>b" },
        help             = { n = "g?" },
        toggleShowCommand        = { n = "<localleader>w" },
        swapEngine               = { n = "<localleader>e" },
        previewLocation          = { n = "<localleader>i" },
        swapReplacementInterpreter = { n = "<localleader>x" },
      },
    },
  },
}
