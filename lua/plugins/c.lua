return {
  {
    "mfussenegger/nvim-lint",
    opts = function(_, opts)
      local lint = require("lint")
      lint.linters.norminette = {
        cmd = "norminette",
        stdin = false,
        args = {},
        stream = "stdout",
        ignore_exitcode = true,
        parser = function(output)
          local diagnostics = {}
          for code, lnum, col, msg in output:gmatch("Error: (%S+)%s+%(line:%s*(%d+), col:%s*(%d+)%):%s*([^\n]*)") do
            table.insert(diagnostics, {
              lnum = tonumber(lnum) - 1,
              col = tonumber(col) - 1,
              message = code .. " " .. msg,
              severity = vim.diagnostic.severity.WARN,
              source = "norminette",
            })
          end
          return diagnostics
        end,
      }
      opts.linters_by_ft = opts.linters_by_ft or {}
      opts.linters_by_ft.c = { "norminette" }
    end,
  },
  {
    "Diogo-ss/42-header.nvim",
    cmd = { "Stdheader" },
    keys = { { "<F1>", "<cmd>Stdheader<cr>", desc = "42 Header" } },
    opts = {
      user = "ajeansel",
      mail = "antoine.jeanselme@learner.42.tech",
    },
  },
}
