vim.api.nvim_create_autocmd("TextYankPost", {
  group = YukiVim.augroup("highlight_yank"),
  callback = function()
    vim.hl.hl_op()
  end,
})
