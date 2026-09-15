require("config.set")
require("config.lazy")
require("config.remap")
require("config.lspconfig")

local function make_transparent()
  local groups = {'Normal', 'NormalNC', 'NormalFloat', 'SignColumn',
                  'StatusLine', 'StatusLineNC', 'EndOfBuffer'}
  for _, group in ipairs(groups) do
    vim.api.nvim_set_hl(0, group, { bg = 'NONE', ctermbg = 'NONE' })
  end
end

local function set_theme()
    require("catppuccin").setup({
        flavour = "macchiato", -- latte, frappe, macchiato, mocha
        background = { -- :h background
            light = "latte",
            dark = "mocha",
        },
        transparent_background = true, -- disables setting the background color.
        float = {
            transparent = true, -- enable transparent floating windows
            solid = false, -- use solid styling for floating windows, see |winborder|
        },
        term_colors = true, -- sets terminal colors (e.g. `g:terminal_color_0`)
        dim_inactive = {
            enabled = false, -- dims the background color of inactive window
            shade = "dark",
            percentage = 0.15, -- percentage of the shade to apply to the inactive window
        },
        no_italic = false, -- Force no italic
        no_bold = false, -- Force no bold
        no_underline = false, -- Force no underline
        styles = { -- Handles the styles of general hi groups (see `:h highlight-args`):
            comments = { "italic" }, -- Change the style of comments
            conditionals = { "italic" },
            loops = {},
            functions = {},
            keywords = {},
            strings = {},
            variables = {},
            numbers = {},
            booleans = {},
            properties = {},
            types = {},
            operators = {},
            -- miscs = {}, -- Uncomment to turn off hard-coded styles
        },
        lsp_styles = { -- Handles the style of specific lsp hl groups (see `:h lsp-highlight`).
            virtual_text = {
                errors = { "italic" },
                hints = { "italic" },
                warnings = { "italic" },
                information = { "italic" },
                ok = { "italic" },
            },
            underlines = {
                errors = { "underline" },
                hints = { "underline" },
                warnings = { "underline" },
                information = { "underline" },
                ok = { "underline" },
            },
            inlay_hints = {
                background = true,
            },
        },
        color_overrides = {},
        custom_highlights = {},
        auto_integrations = true,
        integrations = {
            cmp = true,
            gitsigns = true,
            nvimtree = true,
            notify = false,
            mini = {
                enabled = true,
                indentscope_color = "",
            },
            -- For more plugins integrations please scroll down (https://github.com/catppuccin/nvim#integrations)
        }
    })

    vim.cmd.colorscheme "catppuccin-nvim"
end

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

set_theme()
