return {
    "williamboman/mason.nvim",
    opts = {
        automatic_enable = {
            exclude = { "luau_lsp" },
        },
        registries = {
            "github:mason-org/mason-registry",
            "github:Crashdummyy/mason-registry",
        },
	},
	dependencies = {
		{ "mason-org/mason.nvim", opts = {} },
		"neovim/nvim-lspconfig",
	},
}
