-- Modes
--   normal_mode = 'n',
--   insert_mode = 'i',
--   visual_mode = 'v',
--   visual_block_mode = 'x',
--   term_mode = 't',
--   command_mode = 'c',

-- for netrw
vim.keymap.set("v", "<C-j>", ":m '>+1<CR>gv=gv")
vim.keymap.set("v", "<C-k>", ":m '<-2<CR>gv=gv")

vim.keymap.set("x", "<leader>p", '"_dP')

vim.keymap.set("n", "<C-d>", "<C-d>zz")
vim.keymap.set("n", "<C-u>", "<C-u>zz")

vim.keymap.set("n", "n", "nzzzv")
vim.keymap.set("n", "N", "Nzzzv")

vim.opt.swapfile = false
vim.opt.backup = false
vim.opt.undodir = os.getenv("HOME") .. "/.vim/undodir"
vim.opt.undofile = true

vim.keymap.set("n", "<leader><leader>", ":NvimTreeToggle<cr>")
vim.keymap.set("n", "<leader>ef", ":NvimTreeFindFileToggle<cr>")
vim.keymap.set("n", "<leader>ec", ":NvimTreeCollapse<cr>")
vim.keymap.set("n", "<leader>er", ":NvimTreeRefresh<cr>")

-- Buffer navigation
vim.keymap.set('n', "<leader>bn", ":bnext<CR>", { desc = "Next buffer" })
vim.keymap.set('n', "<leader>bp", ":bprevious<CR>", { desc = "Previous buffer" })

-- Better window navigation
vim.keymap.set("n", "<C-h>", "<C-w>h")
vim.keymap.set("n", "<C-j>", "<C-w>j")
vim.keymap.set("n", "<C-k>", "<C-w>k")
vim.keymap.set("n", "<C-l>", "<C-w>l")

-- Split window
vim.keymap.set("n", "<leader>sh", ":split<Return><C-w>w")
vim.keymap.set("n", "<leader>sv", ":vsplit<Return><C-w>w")
-- switch window
vim.keymap.set("n", "<leader>wx", "<C-w>x", { desc = "Swap windows" })
vim.keymap.set("n", "<leader>wr", "<C-w>r", { desc = "Rotate windows" })
-- Window size change
vim.keymap.set("n", "<C-S-k>", ":resize +3<CR>", { desc = "Increse window hieght" })
vim.keymap.set("n", "<C-S-j>", ":resize -3<CR>", { desc = "Decrese window hieght" })
vim.keymap.set("n", "<C-S-h>", ":vertical resize -3<CR>", { desc = "Decrese window width" })
vim.keymap.set("n", "<C-S-l>", ":vertical resize +3<CR>", { desc = "Increse window width" })

-- Better indent in visual mode
vim.keymap.set("v", "<", "<<", { desc = "Indent left reselcted" })
vim.keymap.set("v", ">", ">>", { desc = "Indent left reselcted" })

-- -- command + c => copy to clipboard
-- vim.keymap.set('v', '<D-c>', '"+y', { noremap = true, silent = true })
-- vim.keymap.set('n', '<D-c>', '"+yy', { noremap = true, silent = true })
-- -- command + v => paste
-- vim.keymap.set('n', '<D-v>', '"+p', { noremap = true, silent = true })

-- Do not yank with x
vim.keymap.set("n", "x", '"_x')

-- Delete a word backwards
vim.keymap.set("n", "dw", 'vb"_d')

-- Select all
vim.keymap.set("n", "<C-a>", "gg<S-v>G")

vim.keymap.set("n", "<leader>q", ":q<cr>")
vim.keymap.set("n", "<leader>w", ":w<cr>")

-- Tab
vim.keymap.set("n", "<leader>to", "<cmd>tabnew<CR>", { desc = "Open new tab" })
vim.keymap.set("n", "<leader>tc", "<cmd>tabclose<CR>", { desc = "Close current tab" })
vim.keymap.set("n", "<leader>tn", "<cmd>tabn<CR>", { desc = "Go to next tab" })
vim.keymap.set("n", "<leader>tp", "<cmd>tabp<CR>", { desc = "Go to previous tab" })
vim.keymap.set("n", "<leader>tf", "<cmd>tabnew %<CR>", { desc = "Open current buffer in new tab" })

-- git diffView
vim.keymap.set("n", "<leader>hd", "<cmd>DiffviewOpen<CR>", silent)
vim.keymap.set("n", "<leader>hf", "<cmd>DiffviewFileHistory %<CR>", silent)
vim.keymap.set("n", "<leader>hc", "<cmd>DiffviewClose<CR>", silent)
vim.keymap.set("n", "<leader>hr", "<cmd>DiffviewRefresh<CR>", silent)


-- neovim terminal
vim.api.nvim_create_autocmd('TermOpen', {
  group = vim.api.nvim_create_augroup('custom-term-open', { clear = true }),
  callback = function()
    vim.opt.number = false
    vim.opt.relativenumber = false
  end,
})
-- split vertical with terminal, left and right
vim.keymap.set("n", "<leader>ssv", function()
  vim.cmd.vnew()
  vim.cmd.term()
  vim.cmd.wincmd("L")
  vim.api.nvim_win_set_width(0, 60)
end)

-- split horizontal with terminal, top and bottom
vim.keymap.set("n", "<leader>ssh", function()
  vim.cmd.new()
  vim.cmd.term()
  vim.cmd.wincmd("J")
  vim.api.nvim_win_set_height(0, 15)
end)
-- escape from terminal
vim.keymap.set('t', "<esc><esc>", "<C-\\><C-n>")
