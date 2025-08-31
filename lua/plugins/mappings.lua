return {
  {
    "AstroNvim/astrocore",
    opts = {
      mappings = {
        n = {
          ["<F5>"] = {
            function()
              if vim.fn.expand "%:e" == "java" then
                vim.cmd "noautocmd write" -- Save without LSP delay

                local dir = vim.fn.expand "%:p:h" -- file directory
                local file = vim.fn.expand "%:t" -- file with extension
                local classname = vim.fn.expand "%:t:r" -- file without extension

                -- Detect package name
                local lines = vim.fn.readfile(vim.fn.expand "%:p")
                local package_name = nil
                for _, line in ipairs(lines) do
                  local pkg = line:match "^%s*package%s+([%w%.]+)%s*;"
                  if pkg then
                    package_name = pkg
                    break
                  end
                end

                local full_classname = package_name and (package_name .. "." .. classname) or classname

                -- Open terminal in split, run program, then enter insert mode automatically
                vim.cmd "split | terminal"
                local term_cmd = "cd " .. dir .. " && javac " .. file .. " && java " .. full_classname
                vim.fn.chansend(vim.b.terminal_job_id, term_cmd .. "\n")
                vim.cmd "startinsert" -- Go straight into terminal insert mode
              else
                print "Not a Java file."
              end
            end,
            desc = "Save, compile & run Java (interactive)",
          },
        },
      },
    },
  },
}
