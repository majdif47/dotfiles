return {
  -- animated cursor trail
  {
    "sphamba/smear-cursor.nvim",
    event = "VeryLazy",
    opts = {
      stiffness = 0.8,
      trailing_stiffness = 0.5,
      stiffness_insert_mode = 0.7,
      trailing_stiffness_insert_mode = 0.7,
      damping = 0.8,
      damping_insert_mode = 0.8,
      distance_stop_animating = 0.5,
      hide_target_hack = false,
    },
  },

  -- sliding cursor / fades / movements
  {
    "echasnovski/mini.animate",
    event = "VeryLazy",
    opts = function()
      local mouse_scrolled = false
      for _, scroll in ipairs({ "Up", "Down" }) do
        local key = "<ScrollWheel" .. scroll .. ">"
        vim.keymap.set({ "", "i" }, key, function()
          mouse_scrolled = true
          return key
        end, { expr = true })
      end

      local animate = require("mini.animate")
      return {
        cursor = { enable = false }, -- handled by smear-cursor
        scroll = { enable = false },  -- instant page up/down
        resize  = { enable = true, timing = animate.gen_timing.linear({ duration = 80, unit = "total" }) },
        open    = { enable = true, timing = animate.gen_timing.linear({ duration = 80, unit = "total" }) },
        close   = { enable = true, timing = animate.gen_timing.linear({ duration = 80, unit = "total" }) },
      }
    end,
  },

  -- inline color preview for hex / tailwind class names
  {
    "brenoprata10/nvim-highlight-colors",
    event = "BufReadPost",
    opts = {
      render = "virtual",
      virtual_symbol = "■",
      enable_named_colors = true,
      enable_tailwind = true,
      -- markdown_inline injection trips up the plugin's treesitter walk
      exclude_filetypes = { "markdown", "markdown_inline" },
    },
  },

  -- rainbow brackets
  {
    "HiPhish/rainbow-delimiters.nvim",
    event = "BufReadPost",
    config = function()
      require("rainbow-delimiters.setup").setup({})
    end,
  },

  -- supercharged jumping (animated)
  {
    "folke/flash.nvim",
    event = "VeryLazy",
    opts = { modes = { search = { enabled = true } } },
    keys = {
      { "s", mode = { "n", "x", "o" }, function() require("flash").jump() end, desc = "Flash" },
      { "S", mode = { "n", "x", "o" }, function() require("flash").treesitter() end, desc = "Flash Treesitter" },
      { "r", mode = "o", function() require("flash").remote() end, desc = "Remote Flash" },
      { "R", mode = { "o", "x" }, function() require("flash").treesitter_search() end, desc = "Treesitter Search" },
      { "<c-s>", mode = { "c" }, function() require("flash").toggle() end, desc = "Toggle Flash Search" },
    },
  },
}
