vim.g.mapleader = ' '

vim.api.nvim_create_autocmd('UIEnter', {
    callback = function()
        vim.o.clipboard = 'unnamedplus'
    end,
})

vim.o.mouse = 'a'
vim.o.relativenumber = true
vim.o.number = true
vim.o.ignorecase = true
vim.o.smartcase = true
-- vim.o.cursorline = true
vim.o.scrolloff = 10
vim.o.list = true
vim.o.listchars = "tab:» ,trail:·,nbsp:␣"
-- vim.o.signcolumn = "yes"
vim.opt.expandtab = true
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4
vim.o.tabstop = 4
vim.o.inccommand = 'split'
vim.o.wrap = false
vim.o.splitbelow = true
vim.o.splitright = true
vim.o.undofile = true -- remember undo history even after closing file
vim.o.confirm = true



vim.keymap.set({ 'n' }, '<Esc>', '<cmd>nohlsearch<CR>', { silent = true })
vim.keymap.set("n", "<M-k>", ":m .-2<CR>==", { desc = "Move line up" })
vim.keymap.set("n", "<M-j>", ":m .+1<CR>==", { desc = "Move line down" })
vim.keymap.set("n", "<leader>e", "<cmd>Ex<CR>", { desc = "Open Netrw Explorer" })
vim.keymap.set("n", "<leader>w", "<cmd>set wrap!<cr>", { desc = "Toggle line wrap" })

-- Fuzzy finder (fzf-lua)
vim.keymap.set({ 'n' }, '<C-p>', '<cmd>FzfLua files<CR>', { desc = 'fzf files' })
vim.keymap.set({ 'n' }, '<C-A-p>', '<cmd>FzfLua live_grep<CR>', { desc = 'fzf live grep' })
vim.keymap.set({ 'n' }, 'gs', '<cmd>FzfLua lsp_document_symbols<CR>', { desc = 'fzf file symbols' })
vim.keymap.set({ 'n' }, 'gS', '<cmd>FzfLua lsp_live_workspace_symbols<CR>', { desc = 'fzf project symbols' })
vim.keymap.set({ 'n' }, 'gt', '<cmd>FzfLua treesitter<CR>', { desc = 'fzf treesitter symbols' })
vim.keymap.set({ 'n' }, '<leader>fh', '<cmd>FzfLua oldfiles<CR>', { desc = 'fzf history' })
vim.keymap.set({ 'n' }, '<leader>fc', '<cmd>FzfLua command_history<CR>', { desc = 'fzf command history' })
vim.keymap.set({ 'n' }, '<leader>fm', '<cmd>FzfLua man_pages<CR>', { desc = 'fzf manpages' })
vim.keymap.set({ 'n' }, '<leader>fq', '<cmd>FzfLua help_tags<CR>', { desc = 'fzf helptags' })



vim.api.nvim_create_autocmd('InsertEnter', {
  callback = function()
    vim.cmd('nohlsearch')
  end,
})

vim.api.nvim_create_autocmd('TextYankPost', {
    desc = 'Highlight when yanking (copying) text',
    callback = function()
        vim.highlight.on_yank()
    end,
})

vim.api.nvim_create_autocmd("BufReadPost", {
    desc = 'Restore last cursor position of file',
    callback = function()
        local mark = vim.api.nvim_buf_get_mark(0, '"')
        local line = mark[1]
        if line > 0 and line <= vim.api.nvim_buf_line_count(0) then
            vim.api.nvim_win_set_cursor(0, mark)
        end
    end,
})

-- :DiffOrig command
vim.cmd([[
command! DiffOrig vert new | set buftype=nofile | read ++edit # | 0d_ | diffthis
\ | wincmd p | diffthis
]])



-- PLUGINS (packer.nvim)
local packer_path = vim.fn.stdpath('data') .. '/site/pack/packer/start/packer.nvim'
local packer_bootstrapped = false
if not vim.loop.fs_stat(packer_path .. '/lua/packer.lua') then
    vim.fn.delete(packer_path, 'rf') -- remove any broken leftover
    local out = vim.fn.system({ 'git', 'clone', '--depth', '1',
        'https://github.com/wbthomason/packer.nvim', packer_path })
    if vim.v.shell_error ~= 0 then
        vim.notify('packer clone failed:\n' .. out, vim.log.levels.ERROR)
        return -- stop here instead of crashing on require
    end
    packer_bootstrapped = true
end
vim.opt.runtimepath:prepend(packer_path)

-- Helper
function _G.setup(mod, opts)
    local ok, m = pcall(require, mod)
    if ok and type(m) == 'table' and m.setup then
        local ok2, err = pcall(m.setup, opts or {})
        if not ok2 then
            vim.notify('Error setting up ' .. mod .. ': ' .. tostring(err), vim.log.levels.WARN)
        end
    end
end

require('packer').startup(function(use)
    use 'wbthomason/packer.nvim'

    -- Fuzzy picker
    use { 'ibhagwan/fzf-lua', commit = '061a4df40f5238782fdd7b380fe55650fadd9384',
    config = function()
        setup('fzf-lua', {
            winopts = { preview = { layout = "vertical" } },
            grep = { hidden = true }, -- show hidden files
        })
    end }

    -- Autocompletion
    use { 'nvim-mini/mini.completion', config = function() setup('mini.completion') end }

    -- Which-key
    use { 'nvim-mini/mini.clue', config = function()
        local ok, miniclue = pcall(require, 'mini.clue')
        if not ok then return end
        miniclue.setup({
            triggers = {
                { mode = { 'n', 'x' }, keys = '<Leader>' },
                { mode = 'n', keys = '[' },
                { mode = 'n', keys = ']' },
                { mode = 'i', keys = '<C-x>' },
                { mode = { 'n', 'x' }, keys = 'g' },
                { mode = { 'n', 'x' }, keys = "'" },
                { mode = { 'n', 'x' }, keys = '`' },
                { mode = { 'n', 'x' }, keys = '"' },
                { mode = { 'i', 'c' }, keys = '<C-r>' },
                { mode = 'n', keys = '<C-w>' },
                { mode = { 'n', 'x' }, keys = 'z' },
                -- My surround / operator key
                { mode = 'n', keys = 'c' },
            },
            clues = {
                miniclue.gen_clues.square_brackets(),
                miniclue.gen_clues.builtin_completion(),
                miniclue.gen_clues.g(),
                miniclue.gen_clues.marks(),
                miniclue.gen_clues.registers(),
                miniclue.gen_clues.windows(),
                miniclue.gen_clues.z(),
                { mode = 'n', keys = 'cs', desc = '+Surround' },
            },
            window = {
                config = { width = math.floor(vim.o.columns * 0.35) },
            },
        })
    end }

    -- Icons
    use 'nvim-tree/nvim-web-devicons'

    -- Pair characters () [] ""
    use { 'nvim-mini/mini.pairs', config = function() setup('mini.pairs') end }

    if packer_bootstrapped then
        require('packer').sync()
    end
end)
