local setup_module = {}

local home_dir = vim.loop.os_homedir()

function setup_module:setup()
    local root_dir = vim.fs.root(0, {
        'pom.xml',
        'mvnw',
        'build.gradle',
        'build.gradle.kts',
        'gradlew',
        '.git',
    })

    if not root_dir then
        vim.notify(
            "Could not find Java project root",
            vim.log.levels.WARN
        )
        return
    end

    local project_name = vim.fn.fnamemodify(root_dir, ':t')

    local workspace_dir =
        home_dir .. '/development/jdtls_data/' .. project_name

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

            '--add-opens',
            'java.base/java.util=ALL-UNNAMED',

            '--add-opens',
            'java.base/java.lang=ALL-UNNAMED',

            '-jar',
            home_dir ..
                '/.local/share/nvim/mason/packages/jdtls/plugins/org.eclipse.equinox.launcher_1.7.200.v20260619-2039.jar',

            '-configuration',
            home_dir ..
                '/.local/share/nvim/mason/packages/jdtls/config_linux',

            '-data',
            workspace_dir,
        },

        root_dir = root_dir,

        capabilities = require("blink.cmp").get_lsp_capabilities(),

        settings = {
            java = {},
        },

        init_options = {
            bundles = {},
        },
    }

    require('jdtls').start_or_attach(config)
end

return setup_module
