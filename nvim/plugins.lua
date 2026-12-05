-- Set up a path for mini.deps
local path_package = vim.fn.stdpath('data') .. '/site'
local mini_path = path_package .. '/pack/deps/start/mini.deps'

-- Clone mini.deps if it doesn't exist yet
if not vim.loop.fs_stat(mini_path) then
  vim.fn.system({
    'git', 'clone', '--filter=blob:none',
    'https://github.com/echasnovski/mini.deps',
    mini_path
  })
end

-- Add to runtime
vim.opt.runtimepath:prepend(mini_path)

-- Now require it
require('mini.deps').setup()

-------------
-- PLUGINS --
-------------

local add = MiniDeps.add

-- mini.deps manages itself
add('echasnovski/mini.deps')

-- fuzzy finder
add('nvim-telescope/telescope.nvim')

-- tree-sitter (needs tree-sitter-cli installed)
add({
  source = 'nvim-treesitter/nvim-treesitter',
  checkout = 'main',
  monitor = 'main',
  hooks = { post_checkout = function() vim.cmd('TSUpdate') end },
})

-- harpoon
add({
  source = 'theprimeagen/harpoon',
  checkout = 'harpoon2',
  monitor = 'harpoon2',
  depends = { 'nvim-lua/plenary.nvim' },
})

-- git
add('tpope/vim-fugitive')

-- diff 
add("martindur/zdiff.nvim")

-- pr reviews
add('smnatale/remark.nvim')

-------------
-- CONFIGS --
-------------

-- TELESCOPE
 
local builtin = require('telescope.builtin')
vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'Telescope find files' })
vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = 'Telescope live grep' })
vim.keymap.set('n', '<leader>f#', builtin.grep_string, { desc = 'Telescope grep word' })
vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = 'Telescope buffers' })
vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = 'Telescope help tags' })
vim.keymap.set('n', '<leader>ft', builtin.treesitter, { desc = 'Telescope symbol search' })
vim.keymap.set('n', '<leader>f.', builtin.resume, { desc = 'Telescope resume search' })
vim.keymap.set('n', '<leader>fm', builtin.man_pages, { desc = 'Telescope man pages search' })

-- TREESITTER
local availiable_langs = require('nvim-treesitter.parsers')
local availiable_parsers = {}
for key, _ in pairs(availiable_langs) do
  table.insert(availiable_parsers, key)
end

vim.api.nvim_create_autocmd('FileType', {
  pattern = availiable_parsers,
  callback = function(args)
    local lang = vim.bo[args.buf].filetype
    require('nvim-treesitter').install({ lang }):wait(1000 * 60 * 5) -- wait max 5 mins
    vim.treesitter.start()
  end,
})

-- HARPOON

local harpoon = require("harpoon")

harpoon:setup()

vim.keymap.set("n", "<leader>a", function() harpoon:list():add() end)
vim.keymap.set("n", "<C-e>", function() harpoon.ui:toggle_quick_menu(harpoon:list()) end)

vim.keymap.set("n", "<C-h>", function() harpoon:list():select(1) end)
vim.keymap.set("n", "<C-t>", function() harpoon:list():select(2) end)
vim.keymap.set("n", "<C-n>", function() harpoon:list():select(3) end)
vim.keymap.set("n", "<C-s>", function() harpoon:list():select(4) end)

-- Toggle previous & next buffers stored within Harpoon list
vim.keymap.set("n", "<C-S-P>", function() harpoon:list():prev() end)
vim.keymap.set("n", "<C-S-N>", function() harpoon:list():next() end)

-- FUGITIVE

vim.keymap.set("n", "<leader>g", ":G<cr>")

-- REMARK.NVIM

require('remark').setup({
  open = "vsplit",
  snippets = true,
  signs = true,
  sign_text = "r",
  virtual_text = false,
  github = {
    mode = "run",
    open = true,
  },
})

vim.keymap.set({ "n", "x" }, "<leader>rc", "<cmd>RemarkComment<cr>")
vim.keymap.set("n", "<leader>rf", "<cmd>RemarkComment!<cr>")
vim.keymap.set("n", "<leader>rd", "<cmd>RemarkDone<cr>")
vim.keymap.set("n", "<leader>rq", "<cmd>RemarkExport quickfix<cr>")
vim.keymap.set("n", "<leader>re", "<cmd>RemarkExport github<cr>")
vim.keymap.set("n", "<leader>rc", "<cmd>RemarkClear<cr>")
vim.keymap.set("n", "<leader>rs", "<cmd>RemarkStart<cr>")

-- Zdiff

vim.keymap.set("n", "<leader>zd", "<cmd>Zdiff<cr>")
vim.keymap.set("n", "<leader>zz", ":Zdiff ")

vim.api.nvim_create_autocmd('FileType', {
  pattern = 'zdiff',
  callback = function(args)
    local opts = { buffer = args.buf, silent = true }

    vim.keymap.set("n", "=",     "<cmd>ZdiffToggle<cr>",  opts)
    vim.keymap.set("n", "<C-y>", "<cmd>ZdiffToggle<cr>",  opts)
    vim.keymap.set("n", "<CR>",  "<cmd>ZdiffOpen<cr>",    opts)
    vim.keymap.set("n", "R",     "<cmd>ZdiffRefresh<cr>", opts)
    vim.keymap.set("n", "q",     "<cmd>bdelete<cr>",      opts)
    vim.keymap.set("n", "<C-c>", "<cmd>bdelete<cr>",      opts)
  end,
})

-- OTHER

-- Modern Treesitter-aware highlight inspector for Neovim main branch
function ShowTSHighlight()
  local bufnr = vim.api.nvim_get_current_buf()
  local row, col = unpack(vim.api.nvim_win_get_cursor(0))
  row = row - 1

  local parser = vim.treesitter.get_parser(bufnr)
  if not parser then
    print("No Treesitter parser found for this buffer.")
    return
  end

  local lang_tree = parser:language_for_range({ row, col, row, col })
  local query = vim.treesitter.query.get(lang_tree:lang(), "highlights")
  if not query then
    print("No highlight query found for this language.")
    return
  end

  local root = lang_tree:parse()[1]:root()
  local results = {}

  for id, node, _ in query:iter_captures(root, bufnr, row, row + 1) do
    local s_row, s_col, e_row, e_col = node:range()
    if row >= s_row and row <= e_row and col >= s_col and col <= e_col then
      local capture_name = query.captures[id] or "unknown"
      table.insert(results, capture_name)
    end
  end

  if #results == 0 then
    print("No Treesitter highlight capture found under cursor.")
  else
    print("Treesitter captures: " .. table.concat(results, ", "))
  end
end

vim.keymap.set('n', '<leader>t', ShowTSHighlight, { desc = "Show Treesitter highlight under cursor" })

-- ipython send
vim.keymap.set("n", "<leader>jr", function()
  require("ipython_send").send_current_cell()
end, { desc = "Send IPython cell to tmux" })

vim.keymap.set("n", "<leader>ja", function()
  require("ipython_send").send_all_cells_up_to_current()
end, { desc = "Send all cells up to current to IPython" })

-- vim:ts=2 sw=2 et:
