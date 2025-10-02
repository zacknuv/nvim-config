vim.loader.enable()

vim.g.mapleader = " "

vim.o.number = true
vim.o.relativenumber = true

vim.o.tabstop = 4
vim.o.shiftwidth = 4
vim.o.expandtab = true

vim.opt.scrolloff = 36

vim.opt.cursorline = true
vim.opt.cursorlineopt = "number"

vim.opt.fillchars = { eob = " " }

vim.opt.cinoptions=":0,l1,g0,(0,W4,m1"

-- Neovide
if vim.g.neovide then
    vim.o.guifont = "IosevkaNerdFontMono:h18"
    vim.g.neovide_position_animation_length = 0
    vim.g.neovide_scroll_animation_length = 0
    vim.g.neovide_scroll_animation_far_lines = 0
    vim.g.neovide_cursor_animation_length = 0
    vim.g.neovide_cursor_short_animation_length = 0
end

-- Lazy-nvim Stuffs
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
    vim.fn.system({
        "git",
        "clone",
        "--filter=blob:none",
        "https://github.com/folke/lazy.nvim.git",
        "--branch=stable", -- latest stable release
        lazypath,
    })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
    {
        "ibhagwan/fzf-lua",
        dependencies = { "nvim-tree/nvim-web-devicons" },
        opts = {}
    },

    {
        'windwp/nvim-autopairs',
        event = "InsertEnter",
        config = true
    },

    {
        "Vonr/align.nvim"
    },

    {
        "wnkz/monoglow.nvim"
    },

    {
        "kaarmu/typst.vim",
    },

    {
        "NeogitOrg/neogit",
        cmd = "Neogit",
        dependencies = {
            "sindrets/diffview.nvim",
            "ibhagwan/fzf-lua",
            "nvim-lua/plenary.nvim",
        },
        config = true
    },
})

vim.cmd.colorscheme("monoglow")

local silent = { silent = true, noremap = true }

vim.keymap.set({"v", "x"}, "<leader>ga", function()
    require("align").align_to_string({
        preview = true,
        regex = true
    })
end, silent)

vim.api.nvim_create_autocmd({ "BufNewFile", "BufWinEnter" }, {
    pattern = { "*.typst" },
    callback = function() vim.bo.filetype = "typst" end,
})

vim.keymap.set({"n", "v"}, "<leader>y", "\"+y")
vim.keymap.set({"n", "v"}, "<leader>p", "\"+p")

vim.keymap.set("n", "<leader>ff", "<CMD>FzfLua files<CR>", silent)
vim.keymap.set("n", "<leader>fb", "<CMD>FzfLua buffers<CR>", silent)
vim.keymap.set("n", "<leader>fg", "<CMD>FzfLua grep_visual<CR>", silent)

vim.keymap.set("n", "<leader>bg", "<CMD>Neogit<CR>", silent)
vim.keymap.set("n", "<leader>bf", "<CMD>Ex<CR>")
