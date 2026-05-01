return {
  {
    "nvim-flutter/flutter-tools.nvim",
    ft = { "dart" },
    dependencies = { "nvim-lua/plenary.nvim", "stevearc/dressing.nvim" },
    opts = {
      ui = { border = "rounded", notification_style = "native" },
      decorations = { statusline = { app_version = true, device = true, project_config = true } },
      widget_guides = { enabled = true },
      closing_tags = { highlight = "Comment", prefix = "// ", enabled = true },
      dev_log = { enabled = true, open_cmd = "tabedit" },
      dev_tools = { autostart = false },
      lsp = {
        color = { enabled = true, background = false, foreground = false, virtual_text = true },
        settings = {
          showTodos = true,
          completeFunctionCalls = true,
          renameFilesWithClasses = "prompt",
          enableSnippets = true,
          updateImportsOnRename = true,
        },
      },
    },
    keys = {
      { "<leader>Ff", "<cmd>Telescope flutter commands<cr>", desc = "Flutter commands" },
      { "<leader>Fr", "<cmd>FlutterRun<cr>", desc = "Flutter Run" },
      { "<leader>FR", "<cmd>FlutterRestart<cr>", desc = "Flutter Restart" },
      { "<leader>Fq", "<cmd>FlutterQuit<cr>", desc = "Flutter Quit" },
      { "<leader>Fd", "<cmd>FlutterDevices<cr>", desc = "Flutter Devices" },
      { "<leader>Fe", "<cmd>FlutterEmulators<cr>", desc = "Flutter Emulators" },
      { "<leader>Fo", "<cmd>FlutterOutlineToggle<cr>", desc = "Flutter Outline" },
    },
    config = function(_, opts)
      require("flutter-tools").setup(opts)
      pcall(require("telescope").load_extension, "flutter")
    end,
  },
}
