local group = vim.api.nvim_create_augroup("jessop_config", { clear = true })

-- Explicitly preserve two-space indentation for JS/TS-family files.
vim.api.nvim_create_autocmd("FileType", {
  group = group,
  pattern = {
    "javascript",
    "javascriptreact",
    "typescript",
    "typescriptreact",
  },
  callback = function()
    vim.opt_local.expandtab = true
    vim.opt_local.shiftwidth = 2
    vim.opt_local.tabstop = 2
    vim.opt_local.softtabstop = 2
  end,
})

vim.api.nvim_create_autocmd("TextYankPost", {
  group = group,
  callback = function()
    vim.highlight.on_yank({ timeout = 150 })
  end,
})
