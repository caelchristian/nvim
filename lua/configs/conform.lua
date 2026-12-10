local options = {
  formatters_by_ft = {
    lua = { "stylua" },
    fsharp = { "fantomas" },
    -- css = { "prettier" },
    -- html = { "prettier" },
  },

  format_on_save = function(bufnr)
    if vim.bo[bufnr].filetype == "fsharp" then
      return { timeout_ms = 2000 }
    end
  end,
}

return options
