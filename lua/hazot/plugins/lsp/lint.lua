return {
    "mfussenegger/nvim-lint",
    event = { "BufReadPre", "BufNewFile" },
    config = function()
        local lint = require("lint")

        -- Linters are resolved from $PATH (mason's bin dir included, see mason.lua).
        lint.linters_by_ft = {
            -- Disable markdown linting: comment out the line below (or set `markdown = {}`).
            -- Disable a single rule instead: { "MD013": false } in a project's .markdownlint.json,
            -- or in ~/.markdownlintrc to apply it everywhere.
            -- Inside a .md file (HTML comments, invisible when rendered):
            --   <!-- markdownlint-disable-file -->              whole file
            --   <!-- markdownlint-disable-file MD013 -->        one rule, whole file
            --   <!-- markdownlint-disable MD013 -->             from here on (re-enable: <!-- markdownlint-enable MD013 -->)
            --   <!-- markdownlint-disable-next-line MD013 -->   next line only
            markdown = { "markdownlint" },
        }

        vim.api.nvim_create_autocmd({ "BufReadPost", "BufWritePost", "InsertLeave" }, {
            group = vim.api.nvim_create_augroup("hazot-lint", { clear = true }),
            callback = function()
                -- Skip linters that aren't installed instead of erroring on every buffer read
                local names = vim.tbl_filter(function(name)
                    local cmd = lint.linters[name].cmd
                    cmd = type(cmd) == "function" and cmd() or cmd
                    return vim.fn.executable(cmd) == 1
                end, lint._resolve_linter_by_ft(vim.bo.filetype))
                lint.try_lint(names)
            end,
        })
    end,
}
