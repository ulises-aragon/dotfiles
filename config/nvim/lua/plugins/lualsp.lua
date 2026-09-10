return {
    "lopi-py/luau-lsp.nvim",

    init = function()
        vim.lsp.config("*", {
            capabilities = {
                workspace = {
                    didChangeWatchedFiles = {
                        dynamicRegistration = true,
                    },
                },
            },
        })
    end,

    opts = function()
        local root = vim.fs.root(0, {
            "default.project.json",
        })

        local is_rojo = root ~= nil

        return {
            platform = {
                type = is_rojo and "roblox" or "standard",
            },

            types = {
                roblox_security_level = "PluginSecurity",
            },

            sourcemap = {
                enabled = is_rojo,
                autogenerate = is_rojo,
                rojo_path = "rojo",
                rojo_project_file = "default.project.json",
                include_non_scripts = true,
                sourcemap_file = "sourcemap.json",
            },

            plugin = {
                enabled = is_rojo,
                port = 3667,
            },

            fflags = {
                enable_new_solver = true,
                sync = true,
            },
        }
    end,
}
