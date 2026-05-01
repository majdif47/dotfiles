local map = vim.keymap.set

-- better up/down
map({ "n", "x" }, "j", "v:count == 0 ? 'gj' : 'j'", { expr = true, silent = true })
map({ "n", "x" }, "k", "v:count == 0 ? 'gk' : 'k'", { expr = true, silent = true })

-- window nav
map("n", "<C-h>", "<C-w>h", { desc = "Window left" })
map("n", "<C-j>", "<C-w>j", { desc = "Window down" })
map("n", "<C-k>", "<C-w>k", { desc = "Window up" })
map("n", "<C-l>", "<C-w>l", { desc = "Window right" })

-- resize windows
map("n", "<C-Up>", "<cmd>resize +2<cr>", { desc = "Increase height" })
map("n", "<C-Down>", "<cmd>resize -2<cr>", { desc = "Decrease height" })
map("n", "<C-Left>", "<cmd>vertical resize -2<cr>", { desc = "Decrease width" })
map("n", "<C-Right>", "<cmd>vertical resize +2<cr>", { desc = "Increase width" })

-- buffers
map("n", "<S-h>",   "<cmd>BufferLineCyclePrev<cr>", { desc = "Prev buffer" })
map("n", "<S-l>",   "<cmd>BufferLineCycleNext<cr>", { desc = "Next buffer" })
map("n", "<Tab>",   "<cmd>BufferLineCycleNext<cr>", { desc = "Next buffer" })
map("n", "<S-Tab>", "<cmd>BufferLineCyclePrev<cr>", { desc = "Prev buffer" })
map("n", "<leader>x",  function() Snacks.bufdelete() end, { desc = "Close buffer (keep window)" })
map("n", "<leader>X",  function() Snacks.bufdelete({ force = true }) end, { desc = "Close buffer FORCE" })
map("n", "<leader>bd", function() Snacks.bufdelete() end, { desc = "Close buffer (keep window)" })
map("n", "<leader>`", "<cmd>e #<cr>", { desc = "Switch to other buffer" })

-- save / quit
map({ "i", "x", "n", "s" }, "<C-s>", "<cmd>w<cr><esc>", { desc = "Save" })
map("n", "<leader>qq", "<cmd>qa<cr>", { desc = "Quit all" })

-- clear search highlight
map({ "i", "n" }, "<esc>", "<cmd>noh<cr><esc>", { desc = "Escape & clear hlsearch" })

-- move lines
map("n", "<A-j>", "<cmd>m .+1<cr>==", { desc = "Move down" })
map("n", "<A-k>", "<cmd>m .-2<cr>==", { desc = "Move up" })
map("i", "<A-j>", "<esc><cmd>m .+1<cr>==gi", { desc = "Move down" })
map("i", "<A-k>", "<esc><cmd>m .-2<cr>==gi", { desc = "Move up" })
map("v", "<A-j>", ":m '>+1<cr>gv=gv", { desc = "Move down" })
map("v", "<A-k>", ":m '<-2<cr>gv=gv", { desc = "Move up" })

-- better indent
map("v", "<", "<gv")
map("v", ">", ">gv")

-- keep cursor centered
map("n", "<C-d>", "<C-d>zz")
map("n", "<C-u>", "<C-u>zz")
map("n", "n", "nzzzv")
map("n", "N", "Nzzzv")

-- splits
map("n", "<leader>|", "<C-w>v", { desc = "Vertical split" })
map("n", "<leader>-", "<C-w>s", { desc = "Horizontal split" })

-- tabs
map("n", "<leader><tab>n", "<cmd>tabnew<cr>", { desc = "New tab" })
map("n", "<leader><tab>l", "<cmd>tabnext<cr>", { desc = "Next tab" })
map("n", "<leader><tab>h", "<cmd>tabprevious<cr>", { desc = "Prev tab" })
map("n", "<leader><tab>x", "<cmd>tabclose<cr>", { desc = "Close tab" })

-- diagnostics
map("n", "]d", function() vim.diagnostic.jump({ count = 1, float = true }) end, { desc = "Next diagnostic" })
map("n", "[d", function() vim.diagnostic.jump({ count = -1, float = true }) end, { desc = "Prev diagnostic" })
map("n", "<leader>cd", vim.diagnostic.open_float, { desc = "Line diagnostics" })

-- new file
map("n", "<leader>fn", "<cmd>enew<cr>", { desc = "New file" })

-- terminal nav
map("t", "<C-h>", "<cmd>wincmd h<cr>", { desc = "Window left" })
map("t", "<C-j>", "<cmd>wincmd j<cr>", { desc = "Window down" })
map("t", "<C-k>", "<cmd>wincmd k<cr>", { desc = "Window up" })
map("t", "<C-l>", "<cmd>wincmd l<cr>", { desc = "Window right" })
map("t", "<esc><esc>", "<C-\\><C-n>", { desc = "Normal mode" })
