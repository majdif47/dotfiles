local opt = vim.opt

opt.number = true
opt.relativenumber = true
opt.cursorline = true
opt.signcolumn = "yes"
opt.scrolloff = 8
opt.sidescrolloff = 8
opt.wrap = false
opt.linebreak = true
opt.breakindent = true

opt.expandtab = true
opt.shiftwidth = 2
opt.tabstop = 2
opt.softtabstop = 2
opt.smartindent = true

opt.ignorecase = true
opt.smartcase = true
opt.hlsearch = false
opt.incsearch = true

opt.splitright = true
opt.splitbelow = true
opt.splitkeep = "screen"

opt.termguicolors = true
opt.background = "dark"
opt.pumheight = 12
opt.pumblend = 10
opt.winblend = 0
opt.conceallevel = 2
opt.list = true
opt.listchars = { tab = "→ ", trail = "·", nbsp = "␣" }
opt.fillchars = {
  foldopen = "▾",
  foldclose = "▸",
  fold = " ",
  foldsep = " ",
  diff = "╱",
  eob = " ",
}

opt.undofile = true
opt.undolevels = 10000
opt.swapfile = false
opt.backup = false
opt.updatetime = 200
opt.timeoutlen = 300

opt.completeopt = "menu,menuone,noselect"
opt.shortmess:append("WIcC")
opt.formatoptions = "jcroqlnt"

opt.mouse = "a"
opt.clipboard = "unnamedplus"
opt.confirm = true

opt.foldlevel = 99
opt.foldlevelstart = 99
opt.foldenable = true
opt.foldmethod = "expr"
opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"

opt.spelllang = { "en" }
opt.spelloptions = "camel"

vim.g.netrw_banner = 0
vim.g.markdown_recommended_style = 0
