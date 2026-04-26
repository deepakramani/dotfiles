return {

    'nvim-telescope/telescope.nvim',
    dependencies = { 
        'nvim-lua/plenary.nvim', 
        { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' } 
    },
    config = function()
        require("telescope").setup({
            defaults = {
                file_ignore_patterns = { "^.git/" },
                prompt_prefix = "🔍 ",
            },
            pickers = {
                find_files = {
                    theme = "ivy"
                }
            },
            extensions = {
                fzf = {}
            }
        })
        require('telescope').load_extension('fzf')
        require("telescope").load_extension("fidget")

        vim.keymap.set("n", "<space>ff", require('telescope.builtin').find_files, { desc = '[F]ind [F]iles' })
        vim.keymap.set("n", "<space>en", function()
            require('telescope.builtin').find_files{
                cwd = vim.fn.stdpath('config'),
                {desc = '[F]ind in nvim [C]onfig'}
            }
        end)
        vim.keymap.set('n', '<leader>fg', require('telescope.builtin').live_grep, { desc = '[F]ind by [G]rep' })
        vim.keymap.set('n', '<leader>km', require('telescope.builtin').keymaps, { desc = 'Find [K]ey[M]aps' })
        vim.keymap.set('n', '<leader>/', require('telescope.builtin').buffers, { desc = '[Find existing buffers]' })
        vim.keymap.set('n', '<leader>fh', require('telescope.builtin').help_tags, { desc = '[F]ind [H]elp' })

        local M ={}
        M.search_dotfiles = function()
                require('telescope.builtin').find_files({
                prompt_title = "< Dotfiles >",
                cwd = '~/.dotfiles',
                file_ignore_patterns = {'.git'},
                hidden = true
            })
        end
        vim.keymap.set('n', '<leader>df', function() M.search_dotfiles() end, {desc="Search [D]ot [F]iles"})


    end,

}
