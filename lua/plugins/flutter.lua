return {
  {
    "akinsho/flutter-tools.nvim",
    ft = "dart",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "stevearc/dressing.nvim",
    },
    config = function()
      require("flutter-tools").setup({
        ui = {
          border = "rounded",
          notification_style = "native",
        },
        decorations = {
          statusline = {
            app_version = true,
            device = true,
          },
        },
        debugger = {
          enabled = true,
          run_via_dap = true,
          register_configurations = function(_)
            require("dap").configurations.dart = {}
            require("dap.ext.vscode").load_launchjs()
          end,
        },
        flutter_lookup_cmd = nil,
        widget_guides = { enabled = true },
        closing_tags = {
          highlight = "Comment",
          prefix = " //",
          enabled = true,
        },
        dev_log = {
          enabled = true,
          notify_errors = true,
          open_cmd = "tabedit",
        },
        dev_tools = {
          autostart = false,
          auto_open_browser = false,
        },
        lsp = {
          color = {
            enabled = true,
            background = false,
            virtual_text = true,
            virtual_text_str = "■",
          },
          settings = {
            showTodos = true,
            completeFunctionCalls = true,
            analysisExcludedFolders = { vim.fn.expand("$HOME/.pub-cache") },
            renameFilesWithClasses = "prompt",
            enableSnippets = true,
            updateImportsOnRename = true,
          },
        },
      })

      -- Keymaps
      local opts = { noremap = true, silent = true }
      vim.keymap.set("n", "<leader>fr", "<cmd>FlutterRun<CR>", vim.tbl_extend("force", opts, { desc = "Flutter Run" }))
      vim.keymap.set("n", "<leader>fR", "<cmd>FlutterReload<CR>", vim.tbl_extend("force", opts, { desc = "Flutter Hot Reload" }))
      vim.keymap.set("n", "<leader>fS", "<cmd>FlutterRestart<CR>", vim.tbl_extend("force", opts, { desc = "Flutter Hot Restart" }))
      vim.keymap.set("n", "<leader>fq", "<cmd>FlutterQuit<CR>", vim.tbl_extend("force", opts, { desc = "Flutter Quit" }))
      vim.keymap.set("n", "<leader>fd", "<cmd>FlutterDevices<CR>", vim.tbl_extend("force", opts, { desc = "Flutter Devices" }))
      vim.keymap.set("n", "<leader>fv", "<cmd>FlutterEmulators<CR>", vim.tbl_extend("force", opts, { desc = "Flutter Emulators" }))
      vim.keymap.set("n", "<leader>fo", "<cmd>FlutterOutlineToggle<CR>", vim.tbl_extend("force", opts, { desc = "Flutter Outline" }))
      vim.keymap.set("n", "<leader>fD", "<cmd>FlutterDevTools<CR>", vim.tbl_extend("force", opts, { desc = "Flutter DevTools" }))
      vim.keymap.set("n", "<leader>fL", "<cmd>FlutterLogClear<CR>", vim.tbl_extend("force", opts, { desc = "Flutter Log Clear" }))
    end,
  },
}
