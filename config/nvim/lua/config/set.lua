vim.g.mapleader = " "

-- relative line numbers
vim.opt.nu = true
vim.opt.relativenumber = true

-- disabling netrw plugin
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

-- 4 space tabs
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth= 4
vim.opt.expandtab = true

-- no text wrapping
vim.opt.wrap = false

-- padding of 8 lines at top and bottom of screen when scrolling and not at EOF
vim.opt.scrolloff = 8

-- no highlighted search, yes incremental search
vim.opt.hlsearch = false
vim.opt.incsearch = true

-- better colors
vim.opt.termguicolors = true

-- fast update time
vim.opt.updatetime = 50

-- clipboard for wsl
if vim.fn.has("wsl") == 1 then
    vim.g.clipboard = {
        name = "windows-clipboard",

        copy = {
            ["+"] = "clip.exe",
            ["*"] = "clip.exe",
        },

        paste = {
            ["+"] = {
                "powershell.exe",
                "-NoProfile",
                "-Command",
                "Get-Clipboard -Raw",
            },
            ["*"] = {
                "powershell.exe",
                "-NoProfile",
                "-Command",
                "Get-Clipboard -Raw",
            },
        },

        cache_enabled = 0,
    }
end
