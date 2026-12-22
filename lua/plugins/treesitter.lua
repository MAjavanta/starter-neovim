return {
    -- PLUGIN: nvim-treesitter (main branch, for Neovim 0.12+)
    -- Needs the tree-sitter CLI and a C compiler to build parsers.
    {
        "nvim-treesitter/nvim-treesitter",
        branch = "main",
        lazy = false, -- the main branch does not support lazy-loading
        build = ":TSUpdate", -- keep parsers updated when the plugin updates
        config = function()
            local ts = require("nvim-treesitter")

            -- Languages to install up front (others are installed when you first open them)
            ts.install({
                "markdown", "markdown_inline", "python", "lua", "gitignore", "dockerfile",
                "json", "yaml", "javascript", "typescript", "tsx", "html", "css",
                "c", "cpp", "bash", "c_sharp", "razor", "xml",
            })

            -- Start highlighting and indentation for every file type that has a parser
            vim.api.nvim_create_autocmd("FileType", {
                group = vim.api.nvim_create_augroup("treesitter_start", { clear = true }),
                callback = function(args)
                    local lang = vim.treesitter.language.get_lang(args.match)
                    if not lang then
                        return
                    end

                    local function start()
                        if pcall(vim.treesitter.start, args.buf, lang) then
                            vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
                        end
                    end

                    if vim.list_contains(ts.get_installed(), lang) then
                        start()
                    elseif vim.list_contains(ts.get_available(), lang) then
                        -- Same as the old auto_install = true
                        ts.install(lang):await(function()
                            vim.schedule(function()
                                if vim.api.nvim_buf_is_valid(args.buf) then
                                    start()
                                end
                            end)
                        end)
                    end
                end,
            })
        end,
    },
    -- PLUGIN: nvim-ts-autotag
    {
        "windwp/nvim-ts-autotag",
        event = "InsertEnter",
        config = function()
            require("nvim-ts-autotag").setup({
                opts = {
                    enable_close = true,            -- auto close tags
                    enable_rename = true,           -- auto rename paired tags
                    enable_close_on_slash = false,  -- don't close on </
                },
                per_filetype = {
                    ["html"] = { enable_close = true },
                },
            })
        end,
    },
}
