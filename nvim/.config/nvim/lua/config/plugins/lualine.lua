return {
    "nvim-lualine/lualine.nvim",
    dependencies = {'nvim-tree/nvim-web-devicons'},
    config = function()
        -- Define word_count function BEFORE setup()
local function word_count()
    local filetypes = {markdown = true, tex = true, qmd = true, txt = true, text = true, quarto = true }
    if not filetypes[vim.bo.filetype] then
        return ''
    end

    local content = table.concat(vim.api.nvim_buf_get_lines(0, 0, -1, false), '\n')

    if vim.bo.filetype == 'tex' then
        -- Remove comments first
        content = content:gsub('%%[^\n]*', '')

        -- Remove preamble (everything before \begin{document})
        content = content:gsub('.*\\begin{document}', '')

        -- Remove everything after \end{document}
        content = content:gsub('\\end{document}.*', '')

        -- Remove common environments that don't contain prose
        local skip_envs = {'equation', 'align', 'gather', 'multline', 'figure', 'table', 'tikzpicture', 'lstlisting', 'verbatim'}
        for _, env in ipairs(skip_envs) do
            content = content:gsub('\\begin{' .. env .. '%*?}.-\\end{' .. env .. '%*?}', '')
        end

        -- Remove bibliography and references sections
        content = content:gsub('\\bibliography{.-}', '')
        content = content:gsub('\\bibliographystyle{.-}', '')

        -- Remove common commands but keep their content where appropriate
        content = content:gsub('\\cite%*?{.-}', '') -- citations
        content = content:gsub('\\ref{.-}', '') -- references
        content = content:gsub('\\label{.-}', '') -- labels
        content = content:gsub('\\includegraphics%[.-%]{.-}', '') -- images
        content = content:gsub('\\includegraphics{.-}', '')

        -- Remove command names but keep braced content (e.g., \textbf{hello} -> hello)
        content = content:gsub('\\[%a]+%*?{([^}]*)}', '%1')

        -- Remove remaining backslash commands without braces
        content = content:gsub('\\[%a]+%*?', '')

        -- Remove curly braces
        content = content:gsub('[{}]', '')

        -- Remove dollar signs (math mode)
        content = content:gsub('%$', '')

    elseif vim.bo.filetype == 'markdown' or vim.bo.filetype == 'qmd' or vim.bo.filetype == 'quarto' then
        -- Remove YAML frontmatter
        content = content:gsub('^%-%-%-.-%-%-%-\n', '')

        -- Remove code blocks
        content = content:gsub('```.-```', '')
        content = content:gsub('`.-`', '')

        -- Remove HTML tags
        content = content:gsub('<[^>]+>', '')

        -- Remove markdown links but keep text
        content = content:gsub('%[(.-)%]%(.--%)', '%1')
        content = content:gsub('%[(.-)%]%[.-%]', '%1')

        -- Remove images
        content = content:gsub('!%[.-%]%(.--%)', '')

        -- Remove headers symbols
        content = content:gsub('^#+%s+', '', 1)
        content = content:gsub('\n#+%s+', '\n')

        -- Remove emphasis markers
        content = content:gsub('%*%*(.-)%*%*', '%1')
        content = content:gsub('%*(.-)%*', '%1')
        content = content:gsub('__(.-)__', '%1')
        content = content:gsub('_(.-)_', '%1')
        content = content:gsub('~~(.-)~~', '%1')

        -- Remove bullet points and list markers
        content = content:gsub('^[%*%-%+]%s+', '')
        content = content:gsub('\n[%*%-%+]%s+', '\n')
        content = content:gsub('^%d+%.%s+', '')
        content = content:gsub('\n%d+%.%s+', '\n')

        -- Remove blockquote markers
        content = content:gsub('^>%s*', '')
        content = content:gsub('\n>%s*', '\n')

        -- Remove horizontal rules
        content = content:gsub('\n%-%-%-+\n', '\n')
        content = content:gsub('\n%*%*%*+\n', '\n')

        -- For qmd: remove R/Python code chunks
        if vim.bo.filetype == 'qmd' then
            content = content:gsub('{r[^}]*}', '')
            content = content:gsub('{python[^}]*}', '')
        end
    end

    -- Count words
    local words = 0
    for _ in content:gmatch('%S+') do
        words = words + 1
    end

    return words .. ' words'
end
        -- NOW call setup() and use the function
        require("lualine").setup({
            options = {
                icons_enabled = true,
                theme = 'material',
                component_separators = { left = '|', right = '|'},
                section_separators = { left = '', right = ''},
                disabled_filetypes = {
                    statusline = {'NvimTree', 'alpha', 'dashboard'},
                    winbar = {},
                },
                globalstatus = true,
            },
            sections = {
                lualine_a = {'mode'},
                lualine_b = {
                    {'branch', icon = ''},
                    {'diff', colored = true}
                },
                lualine_c = {
                    {'filename', path = 1},
                    {'diagnostics', sources = {'nvim_diagnostic'}}
                },
                lualine_x = {
                    {word_count, color = {fg = '#87ceeb'}}, -- Use the function here
                    {"os.date('%b %d, %Y')", icon = ''},
                    {'filetype'}
                },
                lualine_y = {'%02l/%L:%-2v'},
                lualine_z = {'%P'}
            },
            inactive_sections = {
                lualine_a = {},
                lualine_b = {},
                lualine_c = {{'filename', path = 1}},
                lualine_x = {'filetype'},
                lualine_y = {'%l:%c'},
                lualine_z = {}
            },
        })
    end,
}


-- config = function()
--     require("lualine").setup({
--         options = {
--             icons_enabled = true,
--             theme = 'material',
--             component_separators = {},
--             section_separators = {},
--             disabled_filetypes = {'NvimTree'},
--         },
--         sections = {
--             lualine_a = {'mode'},
--             lualine_b = {{'branch'}, {'diff',colored=false}},
--             lualine_c = {'filename',{'diagnostics', sources={'nvim_diagnostic'}}},
--             lualine_x = {"os.date('%b %d,%Y')"}, --brings in date
--             lualine_y = {'%-2v ln: %02l/%L'},
--             lualine_z = {'progress'}
--         },
--         inactive_sections = {
    --             lualine_a = {},
    --             lualine_b = {},
    --             lualine_c = {'%F'},
    --             lualine_x = {'location'},
    --             lualine_y = {},
    --             lualine_z = {}
    --         },
    --     })
    -- end,

