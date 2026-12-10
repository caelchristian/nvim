require("nvchad.configs.lspconfig").defaults()

-- FsAutoComplete 0.83.0 fails to initialize with the experimental adaptive server.
vim.lsp.config("fsautocomplete", { cmd = { "fsautocomplete" } })

local servers = { "html", "cssls", "fsautocomplete", "jsonls" }
vim.lsp.enable(servers)

-- read :h vim.lsp.config for changing options of lsp servers 
