if vim.g.vscode or not YukiVim.is_macos() then
  return
end

require("xcodebuild").setup({})

vim.filetype.add({
  extension = {
    m = "objc",
    mm = "objcpp",
  },
})

vim.lsp.config("sourcekit", {
  cmd = { "xcrun", "sourcekit-lsp" },
  root_dir = function(bufnr, on_dir)
    local fname = vim.api.nvim_buf_get_name(bufnr)
    local root = vim.fs.root(bufnr, {
      "buildServer.json",
      "compile_commands.json",
      "Package.swift",
      function(name)
        return name:match("%.xcodeproj$") ~= nil or name:match("%.xcworkspace$") ~= nil
      end,
      ".git",
    })
    on_dir(root or (fname ~= "" and vim.fs.dirname(fname) or vim.fn.getcwd()))
  end,
})
vim.lsp.enable("sourcekit", true)
