vim.cmd.compiler "dotnet"
vim.b.undo_ftplugin = (vim.b.undo_ftplugin and vim.b.undo_ftplugin .. " | " or "")
  .. "setlocal makeprg< errorformat< | unlet! b:current_compiler"

vim.keymap.set("n", "<leader>fs", "<cmd>FsiShow<CR>", { buffer = true, desc = "F# toggle FSI" })
vim.keymap.set("n", "<leader>fi", "<cmd>call fsharp#sendLineToFsi()<CR>", {
  buffer = true,
  desc = "F# send line to FSI",
})
vim.keymap.set("x", "<leader>fi", ":<C-u>call fsharp#sendSelectionToFsi()<CR><Esc>", {
  buffer = true,
  desc = "F# send selection to FSI",
})
