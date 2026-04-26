return{
        "lervag/vimtex",
        lazy= false,
        config = function()
            vim.g.tex_flavor = "latex"
            vim.o.conceallevel = 1
            vim.g.tex_conceal = "abdgms"
            vim.g.vimtex_compiler_latexmk = { out_dir = "build" }
            vim.g.vimtex_compiler_latexmk_engines = { lualatex = "-lualatex" }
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

}
