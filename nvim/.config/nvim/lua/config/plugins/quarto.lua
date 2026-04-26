return{
    "quarto-dev/quarto-nvim",
    dependencies = {
        "jmbuhr/otter.nvim",
        "nvim-treesitter/nvim-treesitter",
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
    end,
    opts = {
        lspFeatures = {
        enabled = true,
        chunks = 'curly',
      },
    }
}
