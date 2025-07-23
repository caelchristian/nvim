require("nvchad.configs.lspconfig").defaults()

local servers = { "fsautocomplete", "pyright", "kotlin-lsp"}
vim.lsp.enable(servers)

require'lspconfig'.fsautocomplete.setup{
  cmd = {'fsautocomplete', '--adaptive-lsp-server-enabled'},
  root_dir = require'lspconfig'.util.root_pattern("*.sln", "*.fsproj", ".git"),
  init_options = {
    AutomaticWorkspaceInit = true
  }
}

-- read :h vim.lsp.config for changing options of lsp servers 
