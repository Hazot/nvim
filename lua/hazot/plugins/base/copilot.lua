return {
    "zbirenbaum/copilot.lua",
    cmd = "Copilot",
    event = { "BufReadPre", "BufNewFile" },
    keys = {
        { "<leader>ce", "<cmd>Copilot enable<CR>", desc = "Copilot enable" },
        { "<leader>cd", "<cmd>Copilot disable<CR>", desc = "Copilot disable" },
    },
    opts = {
        should_attach = function(bufnr, bufname)
            local bt = vim.bo[bufnr].buftype
            if bt ~= "" then
                return false
            end

            if bufname ~= nil and bufname ~= "" then
                -- Never send secrets to Copilot
                local name = vim.fs.basename(bufname):lower()
                local secret = name:match("^%.env")
                    or name:match("%.env$")
                    or name:match("%.pem$")
                    or name:match("%.key$")
                    or name:match("^id_[%w_]+$")
                    or name:match("^secrets?[%._]")
                    or name:match("credentials")
                    or name == ".netrc"
                    or name == ".npmrc"
                    or name == ".pypirc"
                return not secret
            end

            return vim.bo[bufnr].buflisted
        end,
        panel = {
            enabled = false,
            auto_refresh = true,
        },
        suggestion = {
            enabled = true,
            auto_trigger = true, -- Can also do "space"
            debounce = 75, -- Adjust debounce timing
            auto_accept = false, -- Prevents auto-accepting
            inline_suggestion_length = 100, -- Increase to show more text
            keymap = {
                accept = "<M-l>", -- Alt+l: accept the whole ghost-text suggestion
                accept_word = "<M-w>", -- Alt+w: accept next word
                accept_line = "<M-j>", -- Alt+j: accept next line
                next = "<M-]>", -- Alt+]: cycle to next suggestion
                prev = "<M-[>", -- Alt+[: cycle to previous suggestion
                dismiss = "<C-]>", -- Ctrl+]: dismiss the suggestion
            },
        },
        server_opts_overrides = {
            settings = {
                telemetry = {
                    telemetryLevel = "off",
                },
            },
        },
    },
}
