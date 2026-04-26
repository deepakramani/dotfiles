return {
    { "neovim/nvim-lspconfig",
      dependencies = {
           "folke/lazydev.nvim",
            ft = "lua",
            opts = {
              { path = "${3rd}/luv/library", words = { "vim%.uv" } },
            }
        }
    },
    { "mason-org/mason-lspconfig.nvim",
    dependencies = {
        "mason-org/mason.nvim",
        dependencies = {  "j-hui/fidget.nvim" , opts={}},
        config = function()
          require("mason").setup()
        end
    },
    config = function()
      require("mason-lspconfig").setup()
    end,
   },

   vim.lsp.config("pylsp", {
     settings = {
       pylsp = {
         plugins = {
           pyflakes = { enabled = false },
           pycodestyle = { enabled = false },
           mccabe = { enabled = false },
           autopep8 = { enabled = false },
           yapf = { enabled = false },
           black = { enabled = false },
           isort = { enabled = false },
           mypy = { enabled = false }
         },
       },
     },
   root_markers = { '.git', 'setup.py', 'setup.cfg', 'pyproject.toml', 'requirements.txt' },
   })
}

