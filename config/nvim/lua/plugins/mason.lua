return {
    "mason-org/mason-lspconfig.nvim",
    opts = {
        automatic_enable = {
            exclude = {
                "luau_lsp",
                "roslyn-language-server",
                "jdtls",
            },
        },
    },
    dependencies = {
        {
            "mason-org/mason.nvim", opts = {
                registries = {
                    "github:mason-org/mason-registry",
                    "github:Crashdummyy/mason-registry",
                },
                ensure_installed = {
                    "lua-language-server",
                    "luau-lsp",

                    "xmlformatter",
                    "csharpier",
                    "prettier",

                    "stylua",
                    "bicep-lsp",
                    "html-lsp",
                    "css-lsp",
                    "eslint-lsp",
                    "typescript-language-server",
                    "json-lsp",
                    "rust-analyzer",

                    "roslyn-language-server",
                },
            }
        },
        "neovim/nvim-lspconfig",
    },
}
