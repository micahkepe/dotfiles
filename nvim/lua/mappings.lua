local map = vim.keymap.set

-- Default CTRL-L clears multicursors, but <C-l> is tmux navigation here
local mc_ns = vim.api.nvim_create_namespace "nvim.multicursor"
map("n", "<Esc>", function()
  vim.cmd.nohlsearch()
  vim.api.nvim_buf_clear_namespace(0, mc_ns, 0, -1)
end, { desc = "Clear search highlight and multicursors" })
map("n", "<C-c>", "<cmd>%y+<CR>", { desc = "general copy whole file" })
map("n", "<leader>rn", "<cmd>set rnu!<CR>", { desc = "toggle relative number" })
map("n", "<leader>th", function()
  require("nvchad.themes").open()
end, { desc = "nvchad themes" })

map({ "n", "x" }, "<leader>fm", function()
  require("conform").format { lsp_format = "fallback" }
end, { desc = "general format file" })

map(
  "n",
  "<leader>ds",
  vim.diagnostic.setloclist,
  { desc = "LSP diagnostic loclist" }
)

map("n", "<leader>/", "gcc", { desc = "toggle comment", remap = true })
map("x", "<leader>/", "gc", { desc = "toggle comment", remap = true })

-- tabufline
map("n", "<leader>b", "<cmd>enew<CR>", { desc = "buffer new" })
map("n", "<Tab>", function()
  require("nvchad.tabufline").next()
end, { desc = "buffer goto next" })
map("n", "<S-Tab>", function()
  require("nvchad.tabufline").prev()
end, { desc = "buffer goto prev" })
map("n", "<leader>x", function()
  require("nvchad.tabufline").close_buffer()
end, { desc = "buffer close" })

-- terminals
map("t", "<C-x>", "<C-\\><C-N>", { desc = "terminal escape terminal mode" })
map({ "n", "t" }, "<A-v>", function()
  require("nvchad.term").toggle { pos = "vsp", id = "vtoggleTerm" }
end, { desc = "terminal toggleable vertical term" })
map({ "n", "t" }, "<A-h>", function()
  require("nvchad.term").toggle { pos = "sp", id = "htoggleTerm" }
end, { desc = "terminal toggleable horizontal term" })
map({ "n", "t" }, "<A-i>", function()
  require("nvchad.term").toggle { pos = "float", id = "floatTerm" }
end, { desc = "terminal toggle floating term" })

-- window navigation via vim-tmux-navigator
map("n", "<C-h>", "<cmd>TmuxNavigateLeft<cr>", { desc = "Navigate left" })
map("n", "<C-j>", "<cmd>TmuxNavigateDown<cr>", { desc = "Navigate down" })
map("n", "<C-k>", "<cmd>TmuxNavigateUp<cr>", { desc = "Navigate up" })
map("n", "<C-l>", "<cmd>TmuxNavigateRight<cr>", { desc = "Navigate right" })
map(
  "n",
  "<C-\\>",
  "<cmd>TmuxNavigatePrevious<cr>",
  { desc = "Navigate previous" }
)

-- tmux-sessionizer
map(
  "n",
  "<C-f>",
  "<cmd>silent !tmux neww tmux-sessionizer<CR>",
  { desc = "Launch `tmux-sessionizer`" }
)

-- Map <C-s> to save in normal mode.
map({ "n" }, "<C-s>", "<cmd> w <cr>", { desc = "Save the current buffer " })

-- Remove whitespace in buffer
map(
  "n",
  "<leader>ss",
  ":StripWhitespace<CR>",
  { desc = "Strip whitespace in current buffer" }
)

-- window management
map("n", "<leader>v", "<C-w>v", { desc = "Split window vertically" }) -- split window vertically
map("n", "<leader>sd", "<cmd>close<CR>", { desc = "Close current split" }) -- close current split window
map("n", "<leader>se", "<C-w>=", { desc = "Equalize splits" }) -- equalize split layouts

-- maintain visual context on page navigation and searching
map("n", "<C-d>", "<C-d>zz") -- Keeps cursor centered when going down the page
map("n", "<C-u>", "<C-u>zz") -- Keeps cursor centered when going up the page
map("n", "n", "nzzzv") -- Keeps the search result in the center after jumping to next result
map("n", "N", "Nzzzv") -- Keeps the search result in the center after jumping to previous result

-- New v0.12 Nvim tools (:h news)
-- undo tree
map("n", "<leader>u", function()
  vim.cmd.packadd "nvim.undotree"
  vim.cmd.Undotree()
end, { desc = "Toggle undo tree" })

-- Better navigation when lines are wrapped
-- When a count is provided (e.g., '5j'), then move by physical lines,
-- otherwise default to move by display lines
map("n", "j", "(v:count ? 'j' : 'gj')", { expr = true })
map("n", "k", "(v:count ? 'k' : 'gk')", { expr = true })

-- VimTeX mappings
map(
  "n",
  "<leader>ll",
  "<cmd>VimtexCompile<CR>",
  { desc = "Compile LaTeX document" }
)
map("n", "<leader>lv", "<cmd>VimtexView<CR>", { desc = "View LaTeX document" })
map(
  "n",
  "<leader>le",
  "<cmd>VimtexErrors<CR>",
  { desc = "Open LaTeX errors in Quickfix menu" }
)

-- SPELLING

-- Correct the previous spelling mistake with <C-l> in Insert mode
-- Adapted from:
--  https://castel.dev/post/lecture-notes-1/#correcting-spelling-mistakes-on-the-fly
vim.api.nvim_set_keymap(
  "i",
  "<C-l>",
  "<C-g>u<Esc>[s1z=`]a<C-g>u",
  { noremap = true, silent = true }
)

-- Snacks.nvim QoL mappings
local snacks = require "snacks"
map("n", "<leader>gh", function()
  snacks.gitbrowse.open { what = "repo" }
end, { desc = "Open remote repo in default browser" })

-- switching to snacks.picker over Telescope
-- Options reference:
--  https://github.com/folke/snacks.nvim/blob/main/docs/picker.md
--  find mappings (prefixed with `f`)
map("n", "<leader>ff", function()
  snacks.picker.smart()
end, { desc = "Find files" })
map("n", "<leader>w", function()
  snacks.picker.grep()
end, { desc = "Grep" })
map("n", "<leader>fb", function()
  snacks.picker.buffers()
end, { desc = "Buffers" })
map("n", "<leader>fr", function()
  snacks.picker.recent()
end, { desc = "Recent Files" })
map("n", "<leader>fw", function()
  snacks.picker.grep_word()
end, { desc = "Find Word" })
map("n", "<leader>fd", function()
  snacks.picker.diagnostics()
end, { desc = "Find Diagnostics" })
map("n", "<leader>fh", function()
  snacks.picker.help()
end, { desc = "Find Help" })
-- Open references in Snack's picker instead of Quickfix menu
map("n", "grr", function()
  snacks.picker.lsp_references()
end, { nowait = true, desc = "Goto References" })

-- LSP
-- Vim's own `gd` (local declaration) where no server can answer
map("n", "gd", function()
  if
    next(vim.lsp.get_clients { bufnr = 0, method = "textDocument/definition" })
  then
    vim.lsp.buf.definition()
  else
    vim.cmd "normal! gd"
  end
end, { desc = "LSP Go to definition" })
map("n", "<leader>ra", function()
  require "nvchad.lsp.renamer"()
end, { desc = "LSP Rename" })

map("n", "<leader>ca", function()
  vim.lsp.buf.code_action()
end, { desc = "Show Code Actions" })

map("n", "<leader>cl", function()
  vim.lsp.codelens.enable(not vim.lsp.codelens.is_enabled { bufnr = 0 })
  local cl_enabled = vim.lsp.codelens.is_enabled { bufnr = 0 }
  if cl_enabled then
    vim.notify("CodeLens ON ✔", vim.log.levels.INFO)
  else
    vim.notify("CodeLens OFF ✘", vim.log.levels.INFO)
  end
end, { desc = "Toggle CodeLens for the current buffer" })

map("n", "<leader>ih", function()
  local on = not vim.lsp.inlay_hint.is_enabled { bufnr = 0 }
  vim.lsp.inlay_hint.enable(on, { bufnr = 0 })
  vim.notify(
    "Inlay hints " .. (on and "ON ✔" or "OFF ✘"),
    vim.log.levels.INFO
  )
end, { desc = "Toggle inlay hints for the current buffer" })

-- `rustaceannvim`
map(
  "n",
  "<leader>rd",
  ":RustLsp openDocs<CR>",
  { desc = "Open Rust documentation for the symbol under the cursor" }
)

-- Clear all buffers except the current
-- See: https://stackoverflow.com/a/42071865/25337875
map(
  "n",
  "<leader>cb",
  ":%bd|e#<CR>",
  { desc = "Clear all buffers except for the current buffer" }
)

-- Clear ALL buffers
map("n", "<leader>Cb", ":bufdo bd<CR>", { desc = "Clear all buffers" })

map("n", "<leader>cc", function()
  local fp = vim.api.nvim_buf_get_name(0)
  vim.fn.setreg("+", fp)
end, { desc = "Copy filepath to system clipboard" })

map("n", "<leader>ccl", function()
  local fp = vim.api.nvim_buf_get_name(0)
    .. ":"
    .. vim.api.nvim_win_get_cursor(0)[1]
  vim.fn.setreg("+", fp)
end, { desc = "Copy filepath to system clipboard with line number appended" })

-- Copy relative filepath from the git repository root to system clipboard
local function relative_git_top_path()
  local fp = vim.api.nvim_buf_get_name(0)
  local handle = io.popen "git rev-parse --show-toplevel"
  if not handle then
    vim.notify(
      "Unable to execute `git rev-parse --show-toplevel`",
      vim.log.levels.ERROR
    )
    return
  end
  local git_root = handle:read("*a"):gsub("%s+$", "")
  handle:close()
  return fp:sub(#git_root + 2)
end

map("n", "<leader>cr", function()
  local rel = relative_git_top_path()
  vim.fn.setreg("+", rel)
end, { desc = "Copy relative filepath from Git repo root to system clipboard" })

map("n", "<leader>crl", function()
  local path = relative_git_top_path()
    .. ":"
    .. vim.api.nvim_win_get_cursor(0)[1]
  vim.fn.setreg("+", path)
end, {
  desc = "Copy relative filepath (with line number `:n` appended) from Git repo root to system clipboard",
})

-- QoL
map(
  "n",
  "<leader>Y",
  [["+Y]],
  { desc = "yank from cursor position to end of line" }
)

-- "very magic" (less escaping needed) regexes by default
-- Taken from: https://github.com/jonhoo/configs/blob/master/editor/.config/nvim/init.lua
map("n", "?", "?\\v")
map("n", "/", "/\\v")
map("c", "%s/", "%sm/")

-- Pseudo Emacs

-- Normal mode
map("n", "<A-j>", ":m .+1<CR>==")
map("n", "<A-k>", ":m .-2<CR>==")

-- Visual mode
map("v", "<A-j>", ":m '>+1<CR>gv=gv")
map("v", "<A-k>", ":m '<-2<CR>gv=gv")

-- Quickfix
map("n", "<leader>co", function()
  local qf = vim.fn.getqflist { winid = 0 }

  if qf.winid ~= 0 then
    vim.cmd "cclose"
  else
    vim.cmd "copen"
  end
end, { desc = "Toggle quickfix window" })

map("n", "<leader>cn", function()
  if not pcall(vim.cmd.cnext) then
    pcall(vim.cmd.cfirst)
  end
end, { desc = "Next quickfix item" })

map("n", "<leader>cp", function()
  if not pcall(vim.cmd.cprevious) then
    pcall(vim.cmd.clast)
  end
end, { desc = "Previous quickfix item" })

-- Browser searching alternative for `gx`
map("v", "<leader>sb", function()
  local selected =
    table.concat(vim.fn.getregion(vim.fn.getpos "v", vim.fn.getpos "."), " ")
  local url = string.format(
    "https://search.brave.com/search?q=%s",
    vim.uri.encode(selected)
  )
  vim.ui.open(url)
end)

-- Quick Markdown throwaway buffer
map("n", "<leader>md", function()
  vim.cmd "enew"
  vim.bo.buftype = "nofile"
  vim.bo.bufhidden = "wipe"
  vim.bo.swapfile = false
  vim.bo.filetype = "markdown"
end, { desc = "Create a throwaway Markdown buffer for editing" })

-- See: <https://github.com/git/git/tree/master/contrib/git-jump>
---@param args string[]
local function git_jump(args)
  local cmd = vim.list_extend({ "git", "jump", "--stdout" }, args)
  local lines = vim.fn.systemlist(cmd)
  if vim.v.shell_error ~= 0 or #lines == 0 then
    vim.notify("git jump: nothing found", vim.log.levels.INFO)
    return
  end
  vim.fn.setqflist({}, " ", { title = table.concat(cmd, " "), lines = lines })
  vim.cmd "copen | cfirst"
end

map("n", "<leader>j", function()
  local modes = {
    { args = { "diff" }, desc = "unstaged changes" },
    { args = { "diff", "--cached" }, desc = "staged changes" },
    { args = { "merge" }, desc = "merge conflict markers" },
    { args = { "grep" }, desc = "search for a pattern" },
    { args = { "ws" }, desc = "whitespace errors (diff --check)" },
  }
  vim.ui.select(modes, {
    prompt = "git jump:",
    -- use snacks' `format_item` callback for colors
    ---@diagnostic disable-next-line: redundant-parameter
    format_item = function(m, supports_chunks)
      local name = string.format("%-14s", table.concat(m.args, " "))
      if supports_chunks then
        ---@diagnostic disable-next-line: return-type-mismatch
        return { { name, "Function" }, { " " }, { m.desc, "Comment" } }
      end
      return name .. " " .. m.desc
    end,
  }, function(m)
    if not m then
      return
    end
    if m.args[1] == "grep" then
      vim.ui.input({ prompt = "grep: ", default = "" }, function(pat)
        if pat and pat ~= "" then
          git_jump { "grep", pat }
        end
      end)
    else
      git_jump(m.args)
    end
  end)
end, { desc = "git jump" })
