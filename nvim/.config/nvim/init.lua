print("from init.lua file")

require("config.core.base_settings") -- use `gf` with cursor on base_settings to navigate to the file. `ctrl+o` brings back to here.
require("config.core.keymaps") -- looks into runtime path for lua directory and  dir `core` with `keymaps.lua` file in it. 
-- The dots are like folders.
-- use `:echo nvim_list_runtime_paths()` to get the paths. 
-- For example, for `'/Users/dross/.config/nvim'`, under this parent directory, create `lua/core/keymaps.lua`.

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
    {
      "EdenEast/nightfox.nvim",
      lazy = false,
      priority = 1000,
      config = function()
          vim.cmd.colorscheme("nightfox")
      end
    },
    require("config.plugins.lualine"),
    require("config.plugins.vimtex"),
    require("config.plugins.nvimtree"),
   require("config.plugins.quarto"),
    {"tpope/vim-fugitive"}, -- explicit definition in lazy
    {"tpope/vim-sleuth"},
    require("config.plugins.gitsigns"),
    require("config.plugins.nvimsurround"),
    require("config.plugins.comments"),
    require("config.plugins.autopairs"),
    require("config.plugins.telescope"),
    require("config.plugins.treesitter"),
    require("config.plugins.lsp"),
    require("config.plugins.completions"),

    -- extra themes
    -- {"rafi/awesome-vim-colorschemes'"},
    -- {"morhetz/gruvbox'"},

  },
 -- Set up a keybinding to open Lazy.nvim's plugin manager popup
 vim.api.nvim_set_keymap('n', '<leader>pm', ':Lazy<CR>', { noremap = true, silent = true }),

})

