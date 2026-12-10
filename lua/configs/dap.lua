local dap = require "dap"

local netcoredbg = vim.fn.exepath "netcoredbg"
if netcoredbg == "" then
  netcoredbg = vim.api.nvim_get_runtime_file("netcoredbg/netcoredbg", false)[1] or "netcoredbg"
end

dap.adapters.coreclr = {
  type = "executable",
  command = netcoredbg,
  args = { "--interpreter=vscode" },
}

local function project_dir()
  return vim.fs.root(0, function(name)
    return name:match "%.fsproj$" ~= nil
  end) or vim.fn.getcwd()
end

dap.configurations.fsharp = {
  {
    type = "coreclr",
    name = "Launch F# project",
    request = "launch",
    cwd = project_dir,
    program = function()
      local path = vim.fn.input {
        prompt = "Built F# DLL: ",
        default = vim.fs.joinpath(project_dir(), "bin", "Debug") .. "/",
        completion = "file",
        cancelreturn = "",
      }
      if path == "" then
        return dap.ABORT
      end
      path = vim.fn.fnamemodify(path, ":p")
      if vim.fn.filereadable(path) == 0 then
        vim.notify("Build the F# project and select its DLL.", vim.log.levels.WARN)
        return dap.ABORT
      end
      return path
    end,
  },
}
