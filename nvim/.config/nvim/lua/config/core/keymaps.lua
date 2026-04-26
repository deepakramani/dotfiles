-- lua/core/keymaps.lua

-- Set leader key
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

local map = vim.keymap.set
local opts = { noremap = true, silent = true }

-- Resize windows with Alt + hjkl
map("n", "<M-j>", ":resize -2<CR>", opts)
map("n", "<M-k>", ":resize +2<CR>", opts)
map("n", "<M-h>", ":vertical resize -2<CR>", opts)
map("n", "<M-l>", ":vertical resize +2<CR>", opts)

-- Split windows
map("n", ",h", "<C-w>s", opts) -- horizontal
map("n", ",v", "<C-w>v", opts) -- vertical

-- Buffer navigation
map("n", "<leader>j", ":bnext<CR>", opts)
map("n", "<leader>h", ":bprevious<CR>", opts)

-- Quick escape from insert mode
map("i", "jk", "<Esc>", opts)

-- Save and quit shortcuts
map("i", "<C-s>", "<Esc>:w<CR>", opts)
map("n", "<C-s>", ":w<CR>", opts)
map("n", "<C-Q>", ":wq!<CR>", opts)

-- Select all
map("n", "<C-a>", "ggVG", opts)

-- Clipboard mappings
map("v", "<C-c>", '"*y:let @+=@*<CR>', opts)
map("n", "<C-v>", '"+P', opts)
-- map("n", "<C-v>", '"_P', opts) -- alternative commented out

-- Better tabbing in visual mode
map("v", "<", "<gv", opts)
map("v", ">", ">gv", opts)

-- Spell checker in insert mode
map("i", "<C-l>", "<C-g>u<Esc>[s1z=`]a<C-g>u", opts)

-- Move text up and down
map("v", "<M-j>", ":m '>+1<CR>gv=gv", opts)
map("v", "<M-k>", ":m '<-2<CR>gv=gv", opts)

