require("nvchad.configs.lspconfig").defaults()

vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("FSharpLsp", { clear = true }),
  callback = function(args)
    local client = vim.lsp.get_client_by_id(args.data.client_id)
    if not client or client.name ~= "fsautocomplete" then
      return
    end

    if client:supports_method("textDocument/inlayHint", args.buf) then
      vim.lsp.inlay_hint.enable(true, { bufnr = args.buf })
    end
    if client:supports_method("textDocument/codeLens", args.buf) then
      vim.lsp.codelens.enable(true, { bufnr = args.buf })
    end
  end,
})

local servers = { "html", "cssls", "fsautocomplete", "jsonls" }
vim.lsp.enable(servers)

-- read :h vim.lsp.config for changing options of lsp servers 
