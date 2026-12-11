local o = vim.o
local opt = vim.opt
local g = vim.g

o.laststatus = 3
o.showmode = false
o.splitkeep = "screen"
o.cursorline = true

o.expandtab = true
o.shiftwidth = 2
o.smartindent = true
o.tabstop = 2
o.softtabstop = 2

opt.fillchars = { eob = " " }

o.number = true
o.numberwidth = 2
o.ruler = false

opt.shortmess:append "sI" -- no intro screen

o.splitbelow = true
o.splitright = true
o.timeoutlen = 400

o.updatetime = 250

-- h/l and arrow keys wrap to the previous/next line
opt.whichwrap:append "<>[]hl"

g.loaded_node_provider = 0
g.loaded_python3_provider = 0
g.loaded_perl_provider = 0
g.loaded_ruby_provider = 0

-- Put mason-installed binaries on PATH without loading mason.nvim
vim.env.PATH = vim.fn.stdpath "data" .. "/mason/bin:" .. vim.env.PATH

-- :h fuzzy-matching
vim.cmd "set completeopt+=fuzzy"

-- Git diff
opt.diffopt = {
  "internal",
  "filler",
  "closeoff",
  "indent-heuristic",
  "algorithm:histogram",
  "linematch:60",
  "inline:simple",
}
opt.fillchars:append "diff: "

-- Cursorline
o.cursorlineopt = "both"

-- v0.11: Use rounded border around floating menus
o.winborder = "rounded"

-- Set relative numbering
o.relativenumber = true

-- Spelling
o.spell = true
o.spelllang = "en_us"
o.spellfile = vim.fn.stdpath "config" .. "/spell/en.utf-8.add"

-- Confirmation dialog prompt
o.confirm = true

-- Automatically re-read a file when externally edited.
o.autoread = true

-- Search and replace
o.ignorecase = true -- ignore case letters when searching
o.smartcase = true -- match case if capital letter is present
o.incsearch = true -- show search matches as you type
o.inccommand = "split" -- show live preview of substitute commands

-- disable swapfile
o.swapfile = false

-- use visual bell over beeping because why would I want that ¯\_(ツ)_/¯
o.visualbell = true

o.listchars = "tab:^ ,nbsp:¬,extends:»,precedes:«,trail:•"

o.signcolumn = "yes"

-- clipboard
opt.clipboard:append "unnamedplus"

-- text wrapping
o.wrap = false

-- ensure wild menu is set (plugin or otherwise)
o.wildmenu = true
opt.wildmode = { "longest:full", "full" }
opt.wildoptions = { "pum", "fuzzy" }
o.wildignorecase = true

-- appearance
o.background = "dark"
o.colorcolumn = "80"

-- new Neovim UI module (replaces builtin message + cmdline)
require("vim._core.ui2").enable {}

-- undo history
o.undofile = true
o.undodir = os.getenv "HOME" .. "/.vim/undodir"

-- Recommended options for `auto-session` plugin
o.sessionoptions =
  "blank,buffers,curdir,folds,help,tabpages,winsize,winpos,terminal,localoptions"

-- Logging (turn off to avoid "Large LSP log" warning)
-- https://neovim.discourse.group/t/lsp-log-file-grows-infinitely/3596
-- See `:h  vim.lsp.set_log_level()`
--
-- When debugging a language server, comment this line out to start logging
vim.lsp.log.set_level "WARN"

-- Use ripgrep for :grep
vim.opt.grepprg = "rg --vimgrep"
