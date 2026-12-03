return {
    "MeanderingProgrammer/render-markdown.nvim",
    -- No nvim-treesitter dependency: Neovim bundles the markdown and
    -- markdown_inline parsers this plugin needs.
    dependencies = { "nvim-tree/nvim-web-devicons" },
    ft = { "markdown" },
    keys = {
        { "<leader>tm", "<cmd>RenderMarkdown toggle<cr>", desc = "Toggle markdown rendering" },
    },
    ---@module 'render-markdown'
    ---@type render.md.UserConfig
    opts = {
        completions = { lsp = { enabled = true } },
    },
}
