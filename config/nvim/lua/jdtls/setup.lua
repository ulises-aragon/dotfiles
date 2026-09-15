local setup_module = {}

local home_dir = vim.loop.os_homedir()

function setup_module.setup()
    local project_name = vim.fn.fnamemodify(vim.fn.getcwd(), ':p:h:t')
    local workspace_dir = '/home/ulisesaragon/development/jdtls_data/' .. project_name

    local config = {
        cmd = {
            'java',

            '-Declipse.application=org.eclipse.jdt.ls.core.id1',
            '-Dosgi.bundles.defaultStartLevel=4',
            '-Declipse.product=org.eclipse.jdt.ls.core.product',
            '-Dlog.protocol=true',
            '-Dlog.level=ALL',
            '-Xmx1g',
            '--add-modules=ALL-SYSTEM',
            '--add-opens', 'java.base/java.util=ALL-UNNAMED',
            '--add-opens', 'java.base/java.lang=ALL-UNNAMED',

            '-jar', home_dir..'/.local/share/nvim/mason/packages/jdtls/plugins/org.eclipse.equinox.launcher_1.7.200.v20260619-2039.jar',
            '-configuration', home_dir..'/.local/share/nvim/mason/packages/jdtls/config_linux',

            '-data',
            workspace_dir,
        },
        root_dir = vim.fs.root(0, {'gradlew', '.git', 'mvnw'}),

        settings = {
            java = {},
        },

        init_options = {
            bundles = {}
        },


    }

    require('jdtls').start_or_attach(config)
end

return setup_module
