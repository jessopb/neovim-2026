-- ~/.config/nvim/init.lua

vim.g.mapleader = " "
vim.g.maplocalleader = " "
vim.g.have_nerd_font = false

require("config.options")
require("config.keymaps")
require("config.autocmds")

vim.keymap.set('n', '<leader>pv', vim.cmd.Ex)

-- Bootstrap lazy.nvim --------------------------------------------------------
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

if not vim.uv.fs_stat(lazypath) then
  local output = vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "--branch=stable",
    "https://github.com/folke/lazy.nvim.git",
    lazypath,
  })

  if vim.v.shell_error ~= 0 then
    error("Could not install lazy.nvim:\n" .. output)
  end
end

vim.opt.rtp:prepend(lazypath)

local map = vim.keymap.set

require("lazy").setup({
  -- Fuzzy finding -----------------------------------------------------------
  {
    "nvim-telescope/telescope.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    config = function()
      local telescope = require("telescope")
      local builtin = require("telescope.builtin")

      telescope.setup({
        defaults = {
          file_ignore_patterns = { "node_modules" },
        },
        pickers = {
          find_files = {
            hidden = true,
          },
        },
      })

      map("n", "<leader>ff", builtin.find_files, { desc = "Find files" })
      map("n", "<leader>fg", builtin.live_grep, { desc = "Search text" })
      map("n", "<leader>fb", builtin.buffers, { desc = "Find buffers" })
      map("n", "<leader>fh", builtin.help_tags, { desc = "Search help" })
      map("n", "<leader>fr", builtin.oldfiles, { desc = "Recent files" })
    end,
  },

  -- Git ---------------------------------------------------------------------
  {
    "lewis6991/gitsigns.nvim",
    config = function()
      require("gitsigns").setup({
        on_attach = function(buffer)
          local function bmap(mode, lhs, rhs, desc)
            map(mode, lhs, rhs, { buffer = buffer, desc = desc })
          end

          bmap("n", "]h", require("gitsigns").next_hunk, "Next Git hunk")
          bmap("n", "[h", require("gitsigns").prev_hunk, "Previous Git hunk")
          bmap("n", "<leader>hp", require("gitsigns").preview_hunk, "Preview hunk")
          bmap("n", "<leader>hr", require("gitsigns").reset_hunk, "Reset hunk")
          bmap("n", "<leader>hb", require("gitsigns").blame_line, "Blame line")
        end,
      })
    end,
  },

  {
    "tpope/vim-fugitive",
    cmd = { "Git", "Gdiffsplit", "Gread", "Gwrite", "Glog", "Gblame" },
    keys = {
      { "<leader>gs", "<cmd>Git<cr>", desc = "Git status" },
      { "<leader>gd", "<cmd>Gdiffsplit<cr>", desc = "Git diff" },
      { "<leader>gt", "<cmd>Gdiffsplit!<cr>", desc = "Git diff three way" },
      { "<leader>gb", "<cmd>Git blame<cr>", desc = "Git blame" },
      { "<leader>gl", "<cmd>Git log<cr>", desc = "Git log" },
      { "<leader>gp", "<cmd>Git push<cr>", desc = "Git push" },
      { "<leader>gP", "<cmd>Git pull<cr>", desc = "Git pull" },
    },
  },

  -- LSP and completion ------------------------------------------------------
  { "neovim/nvim-lspconfig" },

  {
    "saghen/blink.cmp",
    version = "1.*",
    dependencies = { "rafamadriz/friendly-snippets" },
    opts = {
      keymap = {
        preset = "default",
        ["<C-space>"] = { "show", "show_documentation", "hide_documentation" },
        ["<C-e>"] = { "hide" },
        ["<CR>"] = { "accept", "fallback" },
      },
      appearance = {
        nerd_font_variant = "mono",
      },
      completion = {
        documentation = { auto_show = false },
        ghost_text = { enabled = false },
      },
      sources = {
        default = { "lsp", "path", "snippets", "buffer" },
      },
      fuzzy = {
        implementation = "prefer_rust_with_warning",
      },
    },
  },

  -- Formatting --------------------------------------------------------------
  {
    "stevearc/conform.nvim",
    config = function()
      
      formatters_by_ft = {
        lua = { "stylua" },
        javascript = { "prettierd", "prettier", stop_after_first = true },
        javascriptreact = { "prettierd", "prettier", stop_after_first = true },
        typescript = { "prettierd", "prettier", stop_after_first = true },
        typescriptreact = { "prettierd", "prettier", stop_after_first = true },
        json = { "prettierd", "prettier", stop_after_first = true },
        css = { "prettierd", "prettier", stop_after_first = true },
        html = { "prettierd", "prettier", stop_after_first = true },
        markdown = { "prettierd", "prettier", stop_after_first = true },
        python = { "ruff_format" },
      }

      if vim.fn.executable("stylua") == 1 then
        formatters_by_ft.lua = { "stylua" }
      end

      local conform = require("conform")

      conform.setup({
        formatters_by_ft = formatters_by_ft, 
        format_on_save = function()
          if not vim.g.autoformat then
            return
          end
          return {
            timeout_ms = 1000,
            lsp_format = "fallback",
          }
        end,
      })

      map({ "n", "v" }, "<leader>f", function()
        conform.format({
          async = true,
          lsp_format = "fallback",
        })
      end, { desc = "Format file or selection" })

      map("n", "<leader>tf", function()
        vim.g.autoformat = not vim.g.autoformat
        vim.notify("Autoformat " .. (vim.g.autoformat and "enabled" or "disabled"))
      end, { desc = "Toggle autoformat" })
    end,
  },
}, {
  defaults = {
    lazy = false,
    version = false,
  },
  install = {
    missing = true,
  },
  checker = {
    enabled = false,
  },
  change_detection = {
    notify = false,
  },
  rocks = {
    enabled = false,
  },
  ui = {
    border = "rounded",
  },
})

-- LSP -----------------------------------------------------------------------
local capabilities = require("blink.cmp").get_lsp_capabilities()

vim.lsp.config("*", {
  capabilities = capabilities,
})

vim.lsp.config("lua_ls", {
  settings = {
    Lua = {
      diagnostics = {
        globals = { "vim" },
      },
      workspace = {
        checkThirdParty = false,
      },
      telemetry = {
        enable = false,
      },
    },
  },
})

-- These executables must already be installed and present in PATH.
vim.lsp.enable({
  "lua_ls",
  "ts_ls",
})

vim.diagnostic.config({
  virtual_text = false,
  severity_sort = true,
  underline = true,
  signs = true,
  float = {
    border = "rounded",
    source = true,
  },
})

vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(event)
    local function lspmap(lhs, rhs, desc)
      map("n", lhs, rhs, { buffer = event.buf, desc = desc })
    end

    lspmap("gd", vim.lsp.buf.definition, "Go to definition")
    lspmap("gD", vim.lsp.buf.declaration, "Go to declaration")
    lspmap("gr", vim.lsp.buf.references, "Find references")
    lspmap("gi", vim.lsp.buf.implementation, "Go to implementation")
    lspmap("K", vim.lsp.buf.hover, "Documentation")
    lspmap("<leader>rn", vim.lsp.buf.rename, "Rename")
    lspmap("<leader>ca", vim.lsp.buf.code_action, "Code action")
    lspmap("<leader>ed", vim.diagnostic.open_float, "Show diagnostic")
    lspmap("[d", vim.diagnostic.goto_prev, "Previous diagnostic")
    lspmap("]d", vim.diagnostic.goto_next, "Next diagnostic")
  end,
})

vim.cmd("syntax enable")
vim.cmd("filetype plugin indent on")
vim.cmd.colorscheme("habamax")
