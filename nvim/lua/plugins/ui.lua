return {
  -- icons
  { "nvim-tree/nvim-web-devicons", lazy = true },
  { "MunifTanjim/nui.nvim", lazy = true },

  -- statusline
  {
    "nvim-lualine/lualine.nvim",
    event = "VeryLazy",
    init = function()
      vim.g.lualine_laststatus = vim.o.laststatus
      if vim.fn.argc(-1) > 0 then
        vim.o.statusline = " "
      else
        vim.o.laststatus = 0
      end
    end,
    opts = function()
      local icons = {
        misc = { dots = "󰇘" },
        diagnostics = { Error = " ", Warn = " ", Hint = " ", Info = " " },
        git = { added = " ", modified = " ", removed = " " },
      }

      vim.o.laststatus = vim.g.lualine_laststatus

      return {
        options = {
          theme = "catppuccin-mocha",
          globalstatus = true,
          component_separators = { left = "", right = "" },
          section_separators   = { left = "", right = "" },
          disabled_filetypes = { statusline = { "dashboard", "alpha", "starter", "snacks_dashboard" } },
        },
        sections = {
          lualine_a = { "mode" },
          lualine_b = { "branch" },
          lualine_c = {
            {
              "diagnostics",
              symbols = {
                error = icons.diagnostics.Error,
                warn  = icons.diagnostics.Warn,
                info  = icons.diagnostics.Info,
                hint  = icons.diagnostics.Hint,
              },
            },
            { "filetype", icon_only = true, separator = "", padding = { left = 1, right = 0 } },
            { "filename", path = 1, symbols = { modified = "  ", readonly = "", unnamed = "" } },
          },
          lualine_x = {
            { function() return require("noice").api.status.command.get() end, cond = function() return package.loaded["noice"] and require("noice").api.status.command.has() end, color = { fg = "#ff9e64" } },
            { function() return require("noice").api.status.mode.get() end, cond = function() return package.loaded["noice"] and require("noice").api.status.mode.has() end, color = { fg = "#ff9e64" } },
            { function() return "  " .. require("dap").status() end, cond = function() return package.loaded["dap"] and require("dap").status() ~= "" end, color = { fg = "#cba6f7" } },
            {
              "diff",
              symbols = {
                added    = icons.git.added,
                modified = icons.git.modified,
                removed  = icons.git.removed,
              },
            },
          },
          lualine_y = {
            { "progress", separator = " ", padding = { left = 1, right = 0 } },
            { "location", padding = { left = 0, right = 1 } },
          },
          lualine_z = {
            function() return " " .. os.date("%R") end,
          },
        },
        extensions = { "neo-tree", "lazy", "trouble", "mason", "quickfix" },
      }
    end,
  },

  -- bufferline (tabs)
  {
    "akinsho/bufferline.nvim",
    event = "VeryLazy",
    keys = {
      { "<leader>bp", "<Cmd>BufferLineTogglePin<CR>",            desc = "Toggle Pin" },
      { "<leader>bP", "<Cmd>BufferLineGroupClose ungrouped<CR>", desc = "Delete Non-Pinned Buffers" },
      { "<leader>bo", "<Cmd>BufferLineCloseOthers<CR>",          desc = "Delete Other Buffers" },
      { "<leader>br", "<Cmd>BufferLineCloseRight<CR>",           desc = "Delete Buffers to the Right" },
      { "<leader>bl", "<Cmd>BufferLineCloseLeft<CR>",            desc = "Delete Buffers to the Left" },
      { "[b",         "<cmd>BufferLineCyclePrev<cr>",            desc = "Prev Buffer" },
      { "]b",         "<cmd>BufferLineCycleNext<cr>",            desc = "Next Buffer" },
      { "[B",         "<cmd>BufferLineMovePrev<cr>",             desc = "Move buffer prev" },
      { "]B",         "<cmd>BufferLineMoveNext<cr>",             desc = "Move buffer next" },
    },
    opts = function()
      return {
        options = {
          mode = "buffers",
          style_preset = require("bufferline").style_preset.minimal,
          themable = true,
          numbers = "ordinal",
          diagnostics = "nvim_lsp",
          diagnostics_indicator = function(_, _, diag)
            local icons = { Error = " ", Warn = " ", Hint = " ", Info = " " }
            local ret = (diag.error and icons.Error .. diag.error .. " " or "")
              .. (diag.warning and icons.Warn .. diag.warning or "")
            return vim.trim(ret)
          end,
          always_show_bufferline = false,
          offsets = {
            { filetype = "neo-tree", text = " 󰉓  Explorer", highlight = "Directory", text_align = "center", separator = true },
            { filetype = "snacks_layout_box" },
          },
          separator_style = "slope",
          show_buffer_close_icons = false,
          show_close_icon = false,
          indicator = { icon = "▎", style = "icon" },
          buffer_close_icon = "󰅖",
          modified_icon = "● ",
          left_trunc_marker = "",
          right_trunc_marker = "",
          max_name_length = 22,
          tab_size = 24,
          enforce_regular_tabs = false,
        },
      }
    end,
    config = function(_, opts)
      require("bufferline").setup(opts)
      vim.api.nvim_create_autocmd("BufAdd", {
        callback = function() vim.schedule(function() pcall(nvim_bufferline) end) end,
      })
    end,
  },

  -- nicer ui replacements (vim.ui.input/select handled by snacks.input + telescope)
  { "stevearc/dressing.nvim", lazy = true, opts = {} },
}
