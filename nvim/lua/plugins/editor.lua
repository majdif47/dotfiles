return {
  -- file explorer
  {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    cmd = "Neotree",
    keys = {
      { "<leader>e", "<cmd>Neotree focus<cr>",  desc = "Focus File Explorer" },
      { "<leader>E", "<cmd>Neotree reveal<cr>", desc = "Reveal in Explorer" },
      { "<leader>ge", "<cmd>Neotree git_status<cr>", desc = "Git Explorer" },
      { "<leader>be", "<cmd>Neotree buffers<cr>", desc = "Buffer Explorer" },
    },
    deactivate = function() vim.cmd("Neotree close") end,
    init = function()
      vim.api.nvim_create_autocmd("BufEnter", {
        group = vim.api.nvim_create_augroup("Neotree_start_directory", { clear = true }),
        desc = "Start Neo-tree with directory",
        once = true,
        callback = function()
          if package.loaded["neo-tree"] then return end
          local stats = vim.uv.fs_stat(vim.fn.argv(0))
          if stats and stats.type == "directory" then require("neo-tree") end
        end,
      })
    end,
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-tree/nvim-web-devicons",
      "MunifTanjim/nui.nvim",
    },
    opts = {
      sources = { "filesystem", "buffers", "git_status" },
      open_files_do_not_replace_types = { "terminal", "Trouble", "trouble", "qf", "Outline" },
      filesystem = {
        bind_to_cwd = false,
        follow_current_file = { enabled = true },
        use_libuv_file_watcher = true,
        filtered_items = {
          visible = false,
          hide_dotfiles = false,
          hide_gitignored = false,
        },
      },
      window = {
        width = 32,
        mappings = {
          ["<space>"] = "none",
          ["Y"] = function(state)
            local node = state.tree:get_node()
            local path = node:get_id()
            vim.fn.setreg("+", path, "c")
            vim.notify(path, vim.log.levels.INFO, { title = "Yanked path" })
          end,
        },
      },
      default_component_configs = {
        indent = { with_expanders = true, expander_collapsed = "", expander_expanded = "", expander_highlight = "NeoTreeExpander" },
        modified = { symbol = "●" },
        git_status = {
          symbols = {
            added = "✚", modified = "", deleted = "✖", renamed = "󰁕",
            untracked = "", ignored = "", unstaged = "󰄱",
            staged = "", conflict = "",
          },
        },
      },
    },
    config = function(_, opts)
      require("neo-tree").setup(opts)
      vim.api.nvim_create_autocmd("TermClose", {
        pattern = "*lazygit",
        callback = function()
          if package.loaded["neo-tree.sources.git_status"] then
            require("neo-tree.sources.git_status").refresh()
          end
        end,
      })
    end,
  },

  -- telescope (fuzzy finder)
  {
    "nvim-telescope/telescope.nvim",
    cmd = "Telescope",
    version = false,
    dependencies = {
      "nvim-lua/plenary.nvim",
      { "nvim-telescope/telescope-fzf-native.nvim", build = "make", cond = function() return vim.fn.executable("make") == 1 end },
      "nvim-telescope/telescope-ui-select.nvim",
    },
    keys = {
      { "<leader><space>", "<cmd>Telescope find_files<cr>", desc = "Find Files" },
      { "<leader>ff",      "<cmd>Telescope find_files<cr>", desc = "Find Files" },
      { "<leader>fg",      "<cmd>Telescope live_grep<cr>",  desc = "Live Grep" },
      { "<leader>fb",      "<cmd>Telescope buffers<cr>",    desc = "Buffers" },
      { "<leader>fr",      "<cmd>Telescope oldfiles<cr>",   desc = "Recent Files" },
      { "<leader>fh",      "<cmd>Telescope help_tags<cr>",  desc = "Help Pages" },
      { "<leader>fk",      "<cmd>Telescope keymaps<cr>",    desc = "Keymaps" },
      { "<leader>fc",      "<cmd>Telescope commands<cr>",   desc = "Commands" },
      { "<leader>fd",      "<cmd>Telescope diagnostics<cr>",desc = "Diagnostics" },
      { "<leader>fs",      "<cmd>Telescope lsp_document_symbols<cr>", desc = "Symbols" },
      { "<leader>fS",      "<cmd>Telescope lsp_dynamic_workspace_symbols<cr>", desc = "Workspace Symbols" },
      { "<leader>/",       "<cmd>Telescope current_buffer_fuzzy_find<cr>", desc = "Buffer Search" },
      { "<leader>fp",      "<cmd>Telescope resume<cr>",     desc = "Resume Last Picker" },
      { "<leader>gc",      "<cmd>Telescope git_commits<cr>",desc = "Git Commits" },
      { "<leader>gs",      "<cmd>Telescope git_status<cr>", desc = "Git Status" },
    },
    opts = function()
      local actions = require("telescope.actions")
      return {
        defaults = {
          prompt_prefix = "   ",
          selection_caret = "  ",
          path_display = { "truncate" },
          sorting_strategy = "ascending",
          layout_config = {
            horizontal = { prompt_position = "top", preview_width = 0.55 },
            vertical = { mirror = false },
            width = 0.87, height = 0.80, preview_cutoff = 120,
          },
          mappings = {
            i = {
              ["<C-n>"] = actions.cycle_history_next,
              ["<C-p>"] = actions.cycle_history_prev,
              ["<C-j>"] = actions.move_selection_next,
              ["<C-k>"] = actions.move_selection_previous,
            },
          },
        },
        extensions = {
          ["ui-select"] = { require("telescope.themes").get_dropdown({}) },
        },
      }
    end,
    config = function(_, opts)
      require("telescope").setup(opts)
      pcall(require("telescope").load_extension, "fzf")
      pcall(require("telescope").load_extension, "ui-select")
    end,
  },

  -- treesitter (main branch — modern API, requires `tree-sitter` CLI)
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    build = ":TSUpdate",
    lazy = false,
    cmd = { "TSUpdate", "TSInstall", "TSUninstall", "TSLog" },
    config = function()
      local langs = {
        "bash", "c", "cpp", "css", "dart", "dockerfile", "gitcommit", "gitignore",
        "go", "gomod", "gosum", "html", "java", "javascript", "jsdoc", "json", "json5",
        "kotlin", "lua", "luadoc", "luap", "make", "markdown", "markdown_inline",
        "python", "query", "regex", "rust", "scss", "sql", "swift", "toml", "tsx",
        "typescript", "vim", "vimdoc", "xml", "yaml",
      }
      -- jsonc removed: main branch dropped the dedicated parser (json handles it now)

      require("nvim-treesitter").setup({
        install_dir = vim.fn.stdpath("data") .. "/site",
      })

      -- install missing parsers in the background
      local installed = require("nvim-treesitter.config").get_installed("parsers")
      local to_install = {}
      for _, l in ipairs(langs) do
        if not vim.tbl_contains(installed, l) then table.insert(to_install, l) end
      end
      if #to_install > 0 then require("nvim-treesitter").install(to_install) end

      -- main branch: highlight/indent are NOT auto-enabled — wire them via FileType
      vim.api.nvim_create_autocmd("FileType", {
        group = vim.api.nvim_create_augroup("ts-start", { clear = true }),
        callback = function(args)
          local lang = vim.treesitter.language.get_lang(vim.bo[args.buf].filetype)
          if not lang or not pcall(vim.treesitter.start, args.buf, lang) then return end
          vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
          vim.wo.foldmethod = "expr"
          vim.wo.foldexpr = "v:lua.vim.treesitter.foldexpr()"
        end,
      })

      -- incremental selection (replaces module config)
      local map = vim.keymap.set
      map("n", "<C-space>", function() vim.cmd("normal! v") vim.treesitter.get_node():parent() end, { desc = "Init selection" })
    end,
  },

  -- treesitter text objects (works with main branch)
  {
    "nvim-treesitter/nvim-treesitter-textobjects",
    branch = "main",
    event = "VeryLazy",
    dependencies = "nvim-treesitter/nvim-treesitter",
    config = function()
      require("nvim-treesitter-textobjects").setup({})
    end,
  },

  -- comment / surround / pair / textobj via mini
  { "echasnovski/mini.pairs",     event = "VeryLazy", opts = {} },
  { "echasnovski/mini.surround",  event = "VeryLazy", opts = {} },
  { "echasnovski/mini.ai",        event = "VeryLazy", opts = {} },
  {
    "echasnovski/mini.comment",
    event = "VeryLazy",
    opts = {
      options = {
        custom_commentstring = function()
          return require("ts_context_commentstring.internal").calculate_commentstring() or vim.bo.commentstring
        end,
      },
    },
    dependencies = { "JoosepAlviste/nvim-ts-context-commentstring", opts = { enable_autocmd = false } },
  },

  -- git signs in gutter
  {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPre", "BufNewFile" },
    opts = {
      signs = {
        add          = { text = "▎" },
        change       = { text = "▎" },
        delete       = { text = "" },
        topdelete    = { text = "" },
        changedelete = { text = "▎" },
        untracked    = { text = "▎" },
      },
      on_attach = function(buffer)
        local gs = package.loaded.gitsigns
        local function map(mode, l, r, desc) vim.keymap.set(mode, l, r, { buffer = buffer, desc = desc }) end
        map("n", "]h", function() if vim.wo.diff then return "]c" end vim.schedule(gs.next_hunk) return "<Ignore>" end, "Next Hunk")
        map("n", "[h", function() if vim.wo.diff then return "[c" end vim.schedule(gs.prev_hunk) return "<Ignore>" end, "Prev Hunk")
        map({ "n", "v" }, "<leader>ghs", ":Gitsigns stage_hunk<CR>",  "Stage Hunk")
        map({ "n", "v" }, "<leader>ghr", ":Gitsigns reset_hunk<CR>",  "Reset Hunk")
        map("n", "<leader>ghS", gs.stage_buffer,                       "Stage Buffer")
        map("n", "<leader>ghu", gs.undo_stage_hunk,                    "Undo Stage Hunk")
        map("n", "<leader>ghR", gs.reset_buffer,                       "Reset Buffer")
        map("n", "<leader>ghp", gs.preview_hunk,                       "Preview Hunk")
        map("n", "<leader>ghb", function() gs.blame_line({ full = true }) end, "Blame Line")
        map("n", "<leader>ghd", gs.diffthis,                           "Diff This")
        map("n", "<leader>ghD", function() gs.diffthis("~") end,        "Diff This ~")
      end,
    },
  },

  -- which-key (keymap discovery)
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    init = function()
      -- snacks.toggle injects a `real = true` field on its mappings to
      -- distinguish toggle actions; which-key's strict validator otherwise
      -- rejects it. Register it as a known (no-op) field.
      local ok, m = pcall(require, "which-key.mappings")
      if ok then m.fields.real = {} end
    end,
    opts = {
      preset = "modern",
      delay = 200,
      icons = { mappings = vim.g.have_nerd_font ~= false },
      spec = {
        { "<leader>b", group = "buffer" },
        { "<leader>c", group = "code" },
        { "<leader>f", group = "find/file" },
        { "<leader>g", group = "git" },
        { "<leader>gh", group = "hunks" },
        { "<leader>q", group = "quit/session" },
        { "<leader>s", group = "search" },
        { "<leader>u", group = "ui/toggle" },
        { "<leader>w", group = "windows" },
        { "<leader>d", group = "diagnostics/quickfix" },
        { "<leader>l", group = "lsp" },
        { "<leader>r", group = "refactor" },
        { "<leader><tab>", group = "tabs" },
      },
    },
    keys = {
      { "<leader>?", function() require("which-key").show({ global = false }) end, desc = "Buffer Local Keymaps" },
    },
  },

  -- diagnostics list
  {
    "folke/trouble.nvim",
    cmd = { "Trouble" },
    opts = { use_diagnostic_signs = true },
    keys = {
      { "<leader>dd", "<cmd>Trouble diagnostics toggle<cr>",                desc = "Diagnostics (Trouble)" },
      { "<leader>dD", "<cmd>Trouble diagnostics toggle filter.buf=0<cr>",   desc = "Buffer Diagnostics" },
      { "<leader>cs", "<cmd>Trouble symbols toggle focus=false<cr>",        desc = "Symbols (Trouble)" },
      { "<leader>cS", "<cmd>Trouble lsp toggle focus=false win.position=right<cr>", desc = "LSP refs/defs/impls" },
      { "<leader>dL", "<cmd>Trouble loclist toggle<cr>",                    desc = "Location List" },
      { "<leader>dQ", "<cmd>Trouble qflist toggle<cr>",                     desc = "Quickfix List" },
    },
  },

  -- todo / fixme / bug comments
  {
    "folke/todo-comments.nvim",
    cmd = { "TodoTrouble", "TodoTelescope" },
    event = "BufReadPost",
    opts = {},
    keys = {
      { "]t",         function() require("todo-comments").jump_next() end, desc = "Next todo comment" },
      { "[t",         function() require("todo-comments").jump_prev() end, desc = "Prev todo comment" },
      { "<leader>dt", "<cmd>Trouble todo toggle<cr>",                      desc = "Todo (Trouble)" },
      { "<leader>st", "<cmd>TodoTelescope<cr>",                            desc = "Todo" },
    },
  },
}
