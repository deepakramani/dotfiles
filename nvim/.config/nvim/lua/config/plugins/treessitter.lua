return {
    "nvim-treesitter/nvim-treesitter",
    lazy = false,
    branch = "master",
    build = ":TSUpdate",
    config = function()
        require("nvim-treesitter.configs").setup ({
            -- A list of parser names, or "all" (the listed parsers MUST always be installed)
            ensure_installed = {
                "lua", "vim", "query", "markdown", 
                "markdown_inline", "python", "dockerfile", 
                "hcl", "html", "bash", "yaml", "json", "jq", "jinja",
                "terraform", "sql"
            },
            sync_install = false,
            auto_install = true,

            incremental_selection = {
                enable = true,
                keymaps = {
                    init_selection = "gnn",  -- Set to false to disable one of the mappings
                    node_incremental = "grn",
                    scope_incremental = "grc",
                    node_decremental = "grm",
                },
            },

            highlight = {
                enable = true,
                disable = function(lang, buf)
                    local max_filesize = 100 * 1024 -- 100 KB
                    local ok, stats = pcall(vim.loop.fs_stat, vim.api.nvim_buf_get_name(buf))
                    if ok and stats and stats.size > max_filesize then
                        return true
                    end
                end,
                additional_vim_regex_highlighting = false,
            },
        })
    end
}

