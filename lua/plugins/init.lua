return {
  {
    "stevearc/conform.nvim",
    event = "BufWritePre",
    opts = require "configs.conform",
  },

  -- These are some examples, uncomment them if you want to see them work!
  {
    "neovim/nvim-lspconfig",
    config = function()
      require "configs.lspconfig"
    end,
  },

  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = { "lua", "luadoc", "printf", "vim", "vimdoc", "fsharp" },
    },
  },

  {
    "ionide/Ionide-vim",
    ft = "fsharp",
    init = function()
      vim.g["fsharp#lsp_auto_setup"] = 0
      vim.g["fsharp#lsp_recommended_colorscheme"] = 0
      vim.g["fsharp#lsp_codelens"] = 0
      vim.g["fsharp#fsi_keymap"] = "none"
    end,
    config = function()
      vim.lsp.config("fsautocomplete", { handlers = require("ionide.config").make_config().handlers })
    end,
  },

  {
    "mfussenegger/nvim-dap",
    dependencies = {
      {
        "Cliffback/netcoredbg-macOS-arm64.nvim",
        cond = function()
          return vim.fn.has "mac" == 1 and vim.uv.os_uname().machine == "arm64"
        end,
      },
    },
    keys = {
      { "<leader>db", function() require("dap").toggle_breakpoint() end, ft = "fsharp", desc = "Toggle breakpoint" },
      { "<leader>dc", function() require("dap").continue() end, ft = "fsharp", desc = "Debug continue" },
      { "<leader>dn", function() require("dap").step_over() end, ft = "fsharp", desc = "Debug step over" },
      { "<leader>di", function() require("dap").step_into() end, ft = "fsharp", desc = "Debug step into" },
      { "<leader>do", function() require("dap").step_out() end, ft = "fsharp", desc = "Debug step out" },
      { "<leader>dq", function() require("dap").terminate() end, ft = "fsharp", desc = "Debug terminate" },
    },
    config = function()
      require "configs.dap"
    end,
  },

  -- test new blink
  -- { import = "nvchad.blink.lazyspec" },
}
