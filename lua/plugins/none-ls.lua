-- Customize None-ls sources

---@type LazySpec
return {
  "jay-babu/mason-null-ls.nvim",
  opts = {
    handlers = {
      checkstyle = function()
        local null_ls = require "null-ls"
        null_ls.register(null_ls.builtins.diagnostics.checkstyle.with {
          extra_args = { "-c", "google_checks.xml" },
        })
      end,
    },
  },
}
