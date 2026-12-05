return {
  {
    "christoomey/vim-tmux-navigator",
    lazy = false,
    cmd = {
      "TmuxNavigateLeft",
      "TmuxNavigateDown",
      "TmuxNavigateUp",
      "TmuxNavigateRight",
      "TmuxNavigatePrevious",
      "TmuxNavigatorProcessList",
    },
    keys = {
      { "<c-h>", "<cmd><C-U>TmuxNavigateLeft<cr>" },
      { "<c-j>", "<cmd><C-U>TmuxNavigateDown<cr>" },
      { "<c-k>", "<cmd><C-U>TmuxNavigateUp<cr>" },
      { "<c-l>", "<cmd><C-U>TmuxNavigateRight<cr>" },
      { "<c-\\>", "<cmd><C-U>TmuxNavigatePrevious<cr>" },
    },
  },
  {
    "nvimdev/dashboard-nvim",
    enabled = true,
    init = function()
      -- mini.animate draws a cursor trail when j/k jump between dashboard items
      vim.api.nvim_create_autocmd("FileType", {
        pattern = "dashboard",
        callback = function(ev)
          vim.b[ev.buf].minianimate_disable = true
        end,
      })
    end,
    opts = function()
      local logo = [[
  _   _  ______ __      __ ______  _____       _____  _____ __      __ ______     _    _  _____  
 | \ | ||  ____|\ \    / /|  ____||  __ \     / ____||_   _|\ \    / /|  ____|   | |  | ||  __ \ 
 |  \| || |__    \ \  / / | |__   | |__) |   | |  __   | |   \ \  / / | |__      | |  | || |__) |
 | . ` ||  __|    \ \/ /  |  __|  |  _  /    | | |_ |  | |    \ \/ /  |  __|     | |  | ||  ___/ 
 | |\  || |____    \  /   | |____ | | \ \    | |__| | _| |_    \  /   | |____    | |__| || |     
 |_| \_||______|    \/    |______||_|  \_\    \_____||_____|    \/    |______|    \____/ |_|     
  ]]

      logo = string.rep("\n", 8) .. logo .. "\n\n"
      -- local opts = {
      --   theme = "hyper",
      --   config = {
      --     week_header = {
      --       enable = true,
      --     },
      --     shortcut = {
      --       { desc = "󰊳 Update", group = "@property", action = "Lazy update", key = "u" },
      --       {
      --         icon = " ",
      --         icon_hl = "@variable",
      --         desc = "Files",
      --         group = "Label",
      --         action = "Telescope find_files",
      --         key = "f",
      --       },
      --       {
      --         desc = " Apps",
      --         group = "DiagnosticHint",
      --         action = "Telescope app",
      --         key = "a",
      --       },
      --       {
      --         desc = " dotfiles",
      --         group = "Number",
      --         action = "Telescope dotfiles",
      --         key = "d",
      --       },
      --     },
      --   },
      -- }
      local opts = {
        theme = "doom",
        hide = {
          -- this is taken care of by lualine
          -- enabling this messes up the actual laststatus setting after loading a file
          statusline = false,
        },
        config = {
          header = vim.split(logo, "\n"),
      -- stylua: ignore
      center = {
        { action = 'lua LazyVim.pick()()',                           desc = " Find File",       icon = " ", key = "f" },
        { action = "ene | startinsert",                              desc = " New File",        icon = " ", key = "n" },
        { action = 'lua LazyVim.pick("oldfiles")()',                 desc = " Recent Files",    icon = " ", key = "r" },
        { action = 'lua LazyVim.pick("live_grep")()',                desc = " Find Text",       icon = " ", key = "g" },
        { action = 'lua LazyVim.pick.config_files()()',              desc = " Config",          icon = " ", key = "c" },
        { action = 'lua require("persistence").load()',              desc = " Restore Session", icon = " ", key = "s" },
        { action = "LazyExtras",                                     desc = " Lazy Extras",     icon = " ", key = "x" },
        { action = "Lazy",                                           desc = " Lazy",            icon = "󰒲 ", key = "l" },
        { action = function() vim.api.nvim_input("<cmd>qa<cr>") end, desc = " Quit",            icon = " ", key = "q" },
      },
          footer = function()
            local stats = require("lazy").stats()
            local ms = (math.floor(stats.startuptime * 100 + 0.5) / 100)
            return { "⚡ Neovim loaded " .. stats.loaded .. "/" .. stats.count .. " plugins in " .. ms .. "ms" }
          end,
        },
      }

      for _, button in ipairs(opts.config.center) do
        button.desc = button.desc .. string.rep(" ", 43 - #button.desc)
        button.key_format = "  %s"
      end

      -- open dashboard after closing lazy
      if vim.o.filetype == "lazy" then
        vim.api.nvim_create_autocmd("WinClosed", {
          pattern = tostring(vim.api.nvim_get_current_win()),
          once = true,
          callback = function()
            vim.schedule(function()
              vim.api.nvim_exec_autocmds("UIEnter", { group = "dashboard" })
            end)
          end,
        })
      end

      return opts
    end,
  },
  {
    "nvim-lualine/lualine.nvim",
    enabled = true,
  },
  -- messages, cmdline and the popupmenu
  {
    "folke/noice.nvim",
    opts = function(_, opts)
      table.insert(opts.routes, {
        filter = {
          event = "notify",
          find = "No information available",
        },
        opts = { skip = true },
      })
      local focused = true
      vim.api.nvim_create_autocmd("FocusGained", {
        callback = function()
          focused = true
        end,
      })
      vim.api.nvim_create_autocmd("FocusLost", {
        callback = function()
          focused = false
        end,
      })
      table.insert(opts.routes, 1, {
        filter = {
          cond = function()
            return not focused
          end,
        },
        view = "notify_send",
        opts = { stop = false },
      })

      opts.commands = {
        all = {
          -- options for the message history that you get with `:Noice`
          view = "split",
          opts = { enter = true, format = "details" },
          filter = {},
        },
      }

      opts.presets.lsp_doc_border = true
    end,
  },

  {
    "rcarriga/nvim-notify",
    enabled = false,
    -- opts = {
    --   timeout = 5000,
    --   background_colour = "#000000",
    --   render = "wrapped-compact",
    -- },
  },

  -- buffer line
  {
    "akinsho/bufferline.nvim",
    opts = {
      options = {
    -- stylua: ignore
    close_command = function(n) Snacks.bufdelete(n) end,
    -- stylua: ignore
    right_mouse_command = function(n) Snacks.bufdelete(n) end,
        diagnostics = "nvim_lsp",
        always_show_bufferline = false,
        diagnostics_indicator = function(_, _, diag)
          local icons = LazyVim.config.icons.diagnostics
          local ret = (diag.error and icons.Error .. diag.error .. " " or "")
            .. (diag.warning and icons.Warn .. diag.warning or "")
          return vim.trim(ret)
        end,
        offsets = {
          {
            filetype = "neo-tree",
            text = "File Explorer",
            highlight = "Directory",
            text_align = "left",
            separator = true,
            separator_style = "slant",
          },
          {
            filetype = "snacks_layout_box",
          },
        },
        ---@param opts { filetype: string }
        get_element_icon = function(opts)
          return opts.filetype and LazyVim.config.icons.ft[opts.filetype] or nil
        end,
        seperator_style = "slant",
      },
    },
  },

  -- filename
  {
    "b0o/incline.nvim",
    dependencies = {},
    event = "BufReadPre",
    priority = 1200,
    config = function()
      local helpers = require("incline.helpers")
      require("incline").setup({
        window = {
          padding = 0,
          margin = { horizontal = 0 },
        },
        render = function(props)
          local filename = vim.fn.fnamemodify(vim.api.nvim_buf_get_name(props.buf), ":t")
          local ft_icon, ft_color = require("nvim-web-devicons").get_icon_color(filename)
          local modified = vim.bo[props.buf].modified
          local buffer = {
            ft_icon and { " ", ft_icon, " ", guibg = ft_color, guifg = helpers.contrast_color(ft_color) } or "",
            " ",
            { filename, gui = modified and "bold,italic" or "bold" },
            " ",
            guibg = "#363944",
          }
          return buffer
        end,
      })
    end,
  },
  -- LazyGit integration with Telescope
  {
    "kdheepak/lazygit.nvim",
    keys = {
      {
        ";c",
        ":LazyGit<Return>",
        silent = true,
        noremap = true,
      },
    },
    -- optional for floating window border decoration
    dependencies = {
      "nvim-lua/plenary.nvim",
    },
  },
  {
    "kristijanhusak/vim-dadbod-ui",
    dependencies = {
      { "tpope/vim-dadbod", lazy = true },
      { "kristijanhusak/vim-dadbod-completion", ft = { "sql", "mysql", "plsql" }, lazy = true },
    },
    cmd = {
      "DBUI",
      "DBUIToggle",
      "DBUIAddConnection",
      "DBUIFindBuffer",
    },
    init = function()
      -- Your DBUI configuration
      vim.g.db_ui_use_nerd_fonts = 1
    end,
    keys = {
      {

        "<leader>d",
        "<cmd>Neotree close<cr><cmd>tabnew<cr><bar><bar><cmd>DBUI<cr>",
      },
    },
  },
  {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    dependencies = {
      "nvim-lua/plenary.nvim",
      -- "nvim-tree/nvim-web-devicons",
      "MunifTanjim/nui.nvim",
      "nvim-mini/mini.icons",
    },
    lazy = false,
    config = function()
      require("neo-tree").setup({
        close_if_last_window = true,
        enable_git_status = true,
        enable_diagnostics = true,
        use_libuv_file_watcher = true,
        default_component_configs = {
          indent = {
            with_expanders = true,
          },
        },
        filesystem = {
          hijack_netrw_behavior = "open_current",
          bind_to_cwd = true,
          follow_current_file = {
            enabled = true,
          },
          filtered_items = {
            visible = false,
            hide_dotfiles = true,
            hide_by_name = {
              "node_modules",
            },
          },
        },
        window = {
          position = "float",
          width = 50,
          mappings = {
            ["t"] = "open_tabnew",
            ["<cr>"] = "open",
            ["<esc>"] = "close_window",
          },
        },
        sort_case_insensitive = false,
        log_level = "info",
        log_to_file = true,
      })
    end,
  },
  {
    "antosha417/nvim-lsp-file-operations",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-neo-tree/neo-tree.nvim", -- makes sure that this loads after Neo-tree.
    },
    config = function()
      require("lsp-file-operations").setup()
    end,
  },
  {
    "s1n7ax/nvim-window-picker",
    version = "2.*",
    config = function()
      require("window-picker").setup({
        filter_rules = {
          include_current_win = false,
          autoselect_one = true,
          -- filter using buffer options
          bo = {
            -- if the file type is one of following, the window will be ignored
            filetype = { "neo-tree", "neo-tree-popup", "notify" },
            -- if the buffer type is one of following, the window will be ignored
            buftype = { "terminal", "quickfix" },
          },
        },
      })
    end,
  },
  {
    "folke/snacks.nvim",
    enabled = true,
    opts = {
      dim = { enabled = false },
    },
  },
  -- markdown-preview.nvim
  {
    "iamcco/markdown-preview.nvim",
    cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
    ft = { "markdown" },
    build = function()
      vim.fn["mkdp#util#install"]()
    end,
    init = function()
      -- optional: definiere Dateitypen, bei denen Preview verfügbar ist
      vim.g.mkdp_filetypes = { "markdown" }
      -- auto-start Preview beim Öffnen? (0 = aus, 1 = an)
      vim.g.mkdp_auto_start = 0
      -- automatisch schließen wenn Buffer wechselt (standard: 1)
      vim.g.mkdp_auto_close = 1
      -- Standardtheme (dark/light)
      vim.g.mkdp_theme = "dark"
    end,
  },
  {
    "MeanderingProgrammer/render-markdown.nvim",
    dependencies = {
      "nvim-treesitter/nvim-treesitter",
      "nvim-mini/mini.nvim",
    },
    ft = { "markdown" },
    config = function()
      require("render-markdown").setup()
    end,
  },
}
