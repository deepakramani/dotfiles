print("This is from lazy.lua file")

-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out, "WarningMsg" },
      { "\nPress any key to exit..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end
vim.opt.rtp:prepend(lazypath)


-- Setup lazy.nvim
require("lazy").setup({
  spec = {
    -- import your plugins
    { 
        "EdenEast/nightfox.nvim",
        lazy = false,
        priority = 1000,
        config = function()
            vim.cmd.colorscheme("nightfox")
        end
    	
    },
    { 
        "lervag/vimtex",
        lazy= false,
        config = function()
            vim.g.tex_flavor = "latex"
            vim.o.conceallevel = 1
            vim.g.tex_conceal = "abdgms"
            vim.g.vimtex_compiler_latexmk = { out_dir = "build" }
            vim.g.vimtex_compiler_latexmk_engines = { xelatex = "-xelatex" }
            vim.g.vimtex_quickfix_open_on_warning = 0
            vim.g.vimtex_quickfix_ignore_filters = {
              [[Underfull \hbox (badness [0-9]*) in paragraph at lines]],
              [[Overfull \hbox ([0-9]*.[0-9]*pt too wide) in paragraph at lines]],
              [[Package hyperref Warning: Token not allowed in a PDF string]],
              [[Package typearea Warning: Bad type area settings!]],
            }

            -- PDF viewer
            if vim.fn.has("macunix") == 1 then
              vim.g.vimtex_view_method = "skim"
              vim.g.vimtex_view_skim_activate = 1
              vim.g.vimtex_view_skim_sync = 1
            else
              vim.g.vimtex_view_method = "zathura"
            end

            -- Key mappings for vimtex
            local map = vim.keymap.set  -- Define a shortcut for key mapping

            local opts = { noremap = true, silent = true }

            map("n", "<localleader>li", "<Plug>(vimtex-info)", opts)
            map("n", "<localleader>lI", "<Plug>(vimtex-info-full)", opts)
            map("n", "<localleader>lt", "<Plug>(vimtex-toc-open)", opts)
            map("n", "<localleader>lT", "<Plug>(vimtex-toc-toggle)", opts)
            map("n", "<localleader>lv", "<Plug>(vimtex-view)", opts)
            map("n", "<localleader>ll", "<Plug>(vimtex-compile)", opts)
            map("n", "<localleader>lL", "<Plug>(vimtex-compile-output)", opts)
            map("n", "<localleader>lr", "<Plug>(vimtex-reverse-search)", opts)
            map("n", "<localleader>lg", "<Plug>(vimtex-status)", opts)

        end
    },
    {
        "kylechui/nvim-surround",
        version = "^3.0.0", -- Use for stability; omit to use `main` branch for the latest features
        event = "VeryLazy",
        config = function()
            require("nvim-surround").setup({
                -- Configuration here, or leave empty to use defaults
            })
        end
    },
    {"numToStr/Comment.nvim"},
    {"tpope/vim-fugitive"},
    {
        "lewis6991/gitsigns.nvim",
        config = function()
            require('gitsigns').setup({
                current_line_blame = true,
                current_line_blame_opts = {
                    virt_text_pos = 'eol'
                }
            })
        end,
    },


    {"nvim-tree/nvim-web-devicons"},
    {
        "nvim-tree/nvim-tree.lua",
        config = function()
            require("nvim-tree").setup({

            actions = {
                open_file={
                    resize_window = true,
                    quit_on_open = true
                }
            },
            git = {ignore = false},-- displays folders mentioned inside gitignore
            renderer = {
                indent_markers = {enable = true},  
                icons = { webdev_colors = true},
                highlight_opened_files = "icon"
                }
        }) 
            vim.api.nvim_set_keymap('n', '<leader>e', ':NvimTreeToggle<CR>', {noremap = true})
            
        end
        
    },
    {
        "nvim-lualine/lualine.nvim",
        config = function()
            require("lualine").setup({
                options = {
                    icons_enabled = true,
                    theme = 'material',
                    component_separators = {},
                    section_separators = {},
                    disabled_filetypes = {'NvimTree'},
                },
                sections = {
                    lualine_a = {'mode'},
                    lualine_b = {{'branch'}, {'diff',colored=false}},
                    lualine_c = {'filename',{'diagnostics', sources={'nvim_diagnostic'}}},
                    lualine_x = {"os.date('%b %d,%Y')"}, --brings in date
                    lualine_y = {'%-2v ln: %02l/%L'},
                    lualine_z = {'progress'}
                },
                inactive_sections = {
                    lualine_a = {},
                    lualine_b = {},
                    lualine_c = {'%F'},
                    lualine_x = {'location'},
                    lualine_y = {},
                    lualine_z = {}
                },
            })
        end,
    },
    {
        "quarto-dev/quarto-nvim",
        dependencies = {
            "jmbuhr/otter.nvim",
        },
        config = function()
            local style = {}
            style.border = { "╭", "─", "╮", "│", "╯", "─", "╰", "│" }
            local otter = require("otter")
            otter.setup{
                lsp = { hover = { border = style.border } }
            }
            local quarto = require("quarto")
        vim.keymap.set('n', '<leader>qp', quarto.quartoPreview, {silent = true, noremap = true})
        end
    },

    -- { import = "config.plugins" },
  },
  -- Configure any other settings here. See the documentation for more details.
  -- colorscheme that will be used when installing plugins.
  -- install = { colorscheme = { "habamax" } },
  -- automatically check for plugin updates
  -- checker = { enabled = true },
})
