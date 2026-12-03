local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

if not (vim.uv or vim.loop).fs_stat(lazypath) then
    local lazyrepo = "https://github.com/folke/lazy.nvim.git"
    local out = vim.fn.system({
        "git",
        "clone",
        "--filter=blob:none",
        "--branch=stable",
        lazyrepo,
        lazypath,
    })
    if vim.v.shell_error ~= 0 then
        vim.api.nvim_echo({
            { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
            { out, "WarningMsg" },
            { "\nPress any key to exit..." },
        }, true, {})
        vim.fn.getchar()
        os.exit(1)
    end
end

vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
    spec = {
        { import = "hazot.plugins.base" },
        { import = "hazot.plugins.lsp" },
    },

    -- colorscheme that will be used when installing plugins.
    install = { colorscheme = { "kanagawa" } },

    -- automatically check for plugin updates
    checker = { enabled = true, notify = false },
    change_detection = { enabled = true, notify = false },

    -- No plugin here needs luarocks; disable hererocks to avoid the install error.
    rocks = { hererocks = false, enabled = false },

    -- lazy resets the runtimepath and guesses the bundled parser dir as
    -- <prefix>/lib64/nvim when /usr/lib64 exists (Ubuntu), dropping the apt
    -- package's /usr/lib/nvim: no markdown/lua/vim parsers. Keep it.
    performance = {
        rtp = { paths = vim.fn.isdirectory("/usr/lib/nvim") == 1 and { "/usr/lib/nvim" } or {} },
    },
})
