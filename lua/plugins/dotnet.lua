return {
    -- PLUGIN: roslyn.nvim (C# language server, the same one VS Code uses)
    -- Install the server once with :MasonInstall roslyn
    -- Keymaps and format-on-save come from lua/plugins/lsp/lspconfig.lua
    {
        "seblyng/roslyn.nvim",
        ft = { "cs", "razor" },
        opts = {
            -- Look for .sln/.slnx files in child folders too
            broad_search = true,
        },
    },
}
