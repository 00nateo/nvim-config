vim.g.lspconfig_deprecation_warnings = false

if not vim.g._lspconfig_warn_suppressed then
    local notify = vim.notify
    vim.notify = function(msg, ...)
        if type(msg) == 'string' and (msg:match('lspconfig.*deprecated') or msg:match('lspconfig.setup failed')) then
            return
        end
        if notify then
            return notify(msg, ...)
        end
    end
    vim.g._lspconfig_warn_suppressed = true
end

local mason_ok, mason = pcall(require, 'mason')
if not mason_ok then
    return
end

local mlsp_ok, mason_lspconfig = pcall(require, 'mason-lspconfig')
if not mlsp_ok then
    return
end

local lspconfig_ok, lspconfig = pcall(require, 'lspconfig')
if not lspconfig_ok then
    return
end

local cmp_lsp_ok, cmp_lsp = pcall(require, 'cmp_nvim_lsp')
if not cmp_lsp_ok then
    return
end

mason.setup({
    ui = {
        icons = {
            package_installed = '✓',
            package_pending = '➜',
            package_uninstalled = '✗',
        },
    },
})

local function is_supported(server)
    local ok_configs, configs = pcall(require, 'lspconfig.configs')
    if ok_configs and configs and configs[server] ~= nil then
        return true
    end

    local ok_module = pcall(require, 'lspconfig.server_configurations.' .. server)
    if ok_module then
        return true
    end

    return false
end

local servers = {
    'bashls',
    'clangd',
    'cssls',
    'dockerls',
    'eslint',
    'gopls',
    'html',
    'jdtls',
    'jsonls',
    'lua_ls',
    'marksman',
    'pyright',
    'rust_analyzer',
    'sqlls',
    'tailwindcss',
    'yamlls',
}

mason_lspconfig.setup({
    ensure_installed = servers,
    automatic_installation = true,
})

local capabilities = cmp_lsp.default_capabilities()

local server_settings = {
    lua_ls = {
        settings = {
            Lua = {
                diagnostics = {
                    globals = { 'vim' },
                },
            },
        },
    },
    jdtls = {
        cmd = { 'jdtls' },
    },
    eslint = {
        settings = {
            format = {
                enable = true,
            },
        },
    },
    tailwindcss = {
        settings = {
            tailwindCSS = {
                experimental = {
                    classRegex = {},
                },
            },
        },
    },
}

local function setup(server)
    if not is_supported(server) then
        return
    end

    local config = server_settings[server] or {}
    local opts = vim.tbl_deep_extend('force', {
        capabilities = capabilities,
    }, config)

    local server_module = lspconfig[server]

    if server_module == nil then
        return
    end

    local ok_setup, err = pcall(function()
        server_module.setup(opts)
    end)

    if not ok_setup then
        vim.schedule(function()
            -- Swallow setup errors silently to avoid startup spam
        end)
    end
end

pcall(function()
    if type(mason_lspconfig.setup_handlers) == 'function' then
        mason_lspconfig.setup_handlers({ function(server)
            setup(server)
        end })
    else
        for _, server in ipairs(mason_lspconfig.get_installed_servers()) do
            setup(server)
        end
    end
end)
