return {
  -- todo: Das ist ein Todo
  -- bug: hier ein bug
  -- warning: Hier ist eine warning
  -- info: Nur zur info
  -- perf: Das könnte optimiert werden
  -- Test: Das sollte test color sein
  -- hack: Das ist ein hack
  -- note: Das ist eine Notiz
  "folke/todo-comments.nvim",
  dependencies = { "nvim-lua/plenary.nvim" },
  event = { "BufReadPost", "BufNewFile" },
  opts = {
    signs = true,
    sign_priority = 8,
    keywords = {
      FIX = { icon = " ", color = "error", alt = { "FIXME", "BUG", "FIXIT", "ISSUE", "fix", "Fix", "bug", "Bug" } },
      TODO = { icon = " ", color = "todo", alt = { "ToDo", "todo", "Todo" } },
      HACK = { icon = " ", color = "hack", alt = { "hack", "Hack" } },
      WARN = { icon = " ", color = "warning", alt = { "WARNING", "XXX", "warn", "Warn", "warning" } },
      PERF = { icon = " ", color = "perf", alt = { "OPTIM", "PERFORMANCE", "OPTIMIZE", "perf", "Perf", "opti" } },
      NOTE = { icon = " ", color = "hint", alt = { "note", "Note" } },
      TEST = { icon = "⏲ ", color = "test", alt = { "TESTING", "PASSED", "FAILED", "test", "Test" } },
      INFO = { icon = " ", color = "info", alt = { "INFO", "info", "Info" } },
    },
    highlight = {
      multiline = true,
      before = "",
      keyword = "wide",
      after = "fg",
      pattern = [[(KEYWORDS)\s*:]],
      comments_only = true,
      max_line_len = 400,
    },
    colors = {
      error = { "#DC2626" },
      warning = { "#FBBF24" },
      info = { "#2563EB" },
      hint = { "#FF00FF" },
      default = { "#7C3AED" },
      hack = { "#FF4500" },
      todo = { "#00BFFF" },
      test = { "#10B981" },
      perf = { "#8cc488" },
    },
    search = {
      command = "rg",
      args = {
        "--color=never",
        "--no-heading",
        "--with-filename",
        "--line-number",
        "--column",
      },
      pattern = [[\b(KEYWORDS):]],
    },
  },
  keys = {
    {
      "]t",
      function()
        require("todo-comments").jump_next()
      end,
      desc = "Next Todo Comment",
    },
    {
      "[t",
      function()
        require("todo-comments").jump_prev()
      end,
      desc = "Previous Todo Comment",
    },
    {
      "<leader>xt",
      "<cmd>Trouble todo toggle<cr>",
      desc = "Todo (Trouble)",
    },
    {
      "<leader>xT",
      "<cmd>Trouble todo toggle filter = {tag = {TODO,FIX,FIXME}}<cr>",
      desc = "Todo/Fix/Fixme (Trouble)",
    },
    { "<leader>st", "<cmd>TodoTelescope<cr>", desc = "Todo" },
    {
      "<leader>sT",
      "<cmd>TodoTelescope keywords=TODO,FIX,FIXME<cr>",
      desc = "Todo/Fix/Fixme",
    },
  },
}
