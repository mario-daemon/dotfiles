
-- Enable faster startup by caching compiled Lua modules
vim.loader.enable()

-- Set <space> as the leader key
-- See `:h mapleader`
-- NOTE: Must happen before plugins are loaded (otherwise wrong leader will be used)
vim.g.mapleader = ' '


-- OPTIONS
--
-- See `:h vim.o`
-- NOTE: You can change these options as you wish!
-- For more options, you can see `:h option-list`
-- To see documentation for an option, you can use `:h 'optionname'`, for example `:h 'number'`
-- (Note the single quotes)


-- Sync clipboard between OS and Neovim. Schedule the setting after `UIEnter` because it can
-- increase startup-time. Remove this option if you want your OS clipboard to remain independent.
-- See `:h 'clipboard'`
vim.api.nvim_create_autocmd('UIEnter', {
    callback = function()
        vim.o.clipboard = 'unnamedplus'
    end,
})

-- Enable mouse mode, can be useful for resizing splits for example!
vim.o.mouse = 'a'

-- Show line numbers relative to where the cursor is.
-- Affects the 'number' option above, see `:h number_relativenumber`.
vim.o.relativenumber = true
vim.o.number = true -- Show line numbers in a column.

-- Case-insensitive searching UNLESS \C or one or more capital letters in the search term
vim.o.ignorecase = true
vim.o.smartcase = true

vim.o.cursorline = true -- Highlight the line where the cursor is on.
vim.o.scrolloff = 10 -- Keep this many screen lines above/below the cursor.
vim.o.list = true -- Show <tab> and trailing spaces.
vim.o.listchars = "tab:» ,trail:·,nbsp:␣"
vim.o.signcolumn = "yes"


vim.opt.expandtab = true
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4
vim.o.tabstop = 4

vim.o.inccommand = 'split'
vim.o.wrap = false -- wrap on, to scroll between visual lines use gj and gk
vim.o.smoothscroll = true
vim.o.splitbelow = true
vim.o.splitright = true

vim.o.undofile =  true

-- If performing an operation that would fail due to unsaved changes in the buffer (like `:q`),
-- instead raise a dialog asking if you wish to save the current file(s). See `:h 'confirm'`
vim.o.confirm = true


-- KEYMAPS
--
-- See `:h vim.keymap.set()`, `:h mapping`, `:h keycodes`

-- Use <Esc> to exit terminal mode
vim.keymap.set('t', '<Esc>', '<C-\\><C-n>')

-- clear serach selections with Esc
vim.keymap.set({ 'n' }, '<Esc>', '<cmd>nohlsearch<CR>', { silent = true })


-- Map <A-j>, <A-k>, <A-h>, <A-l> to navigate between windows in any modes
--vim.keymap.set({ 't', 'i' }, '<A-h>', '<C-\\><C-n><C-w>h')
--vim.keymap.set({ 't', 'i' }, '<A-j>', '<C-\\><C-n><C-w>j')
--vim.keymap.set({ 't', 'i' }, '<A-k>', '<C-\\><C-n><C-w>k')
--vim.keymap.set({ 't', 'i' }, '<A-l>', '<C-\\><C-n><C-w>l')
--vim.keymap.set({ 'n' }, '<A-h>', '<C-w>h')
--vim.keymap.set({ 'n' }, '<A-j>', '<C-w>j')
--vim.keymap.set({ 'n' }, '<A-k>', '<C-w>k')
--vim.keymap.set({ 'n' }, '<A-l>', '<C-w>l')

-- move lines with Alt+J/K
vim.keymap.set("n", "<M-k>", ":m .-2<CR>==", { desc = "Move line up" })
vim.keymap.set("n", "<M-j>", ":m .+1<CR>==", { desc = "Move line down" })

vim.keymap.set("n", "<leader>e", "<cmd>Ex<CR>", { desc = "Open Netrw Explorer" })
vim.keymap.set("n", "<leader>w", "<cmd>set wrap!<cr>", { desc = "Toggle line wrap" })

vim.keymap.set("n", "<leader>i", "<cmd>ToggleIndent<CR>", { desc = "Toggle spaces/tabs indent" })
vim.keymap.set({ "n", "t" }, "<C-ñ>", "<cmd>ToggleTerminal<CR>", { desc = "Toggle fullscreen terminal" })

-- Fuzzy finder
vim.keymap.set({ 'n' }, '<C-p>', '<cmd>Fzf combine pickers=files<CR>', { desc = 'fzf files' })
vim.keymap.set({ 'n' }, '<C-A-p>', '<cmd>Fzf live_grep<CR>', { desc = 'fzf live grep' })
vim.keymap.set({ 'n' }, 'gs', '<cmd>Fzf lsp_document_symbols<CR>', { desc = 'fzf file symbols' })
vim.keymap.set({ 'n' }, 'gS', '<cmd>Fzf lsp_live_workspace_symbols<CR>', { desc = 'fzf project symbols' })
vim.keymap.set({ "n" }, 'gt', "<cmd>Fzf treesitter<CR>", { desc = 'fzf treesitter symbols' }) -- like lsp_document_symbols but with treesitter
vim.keymap.set({ 'n' }, '<leader>fh', '<cmd>Fzf history<CR>', { desc = 'fzf history' })
vim.keymap.set({ 'n' }, '<leader>fc', '<cmd>Fzf command_history<CR>', { desc = 'fzf command history' })
--vim.keymap.set({ 'n' }, '<leader>fz', '<cmd>Fzf zoxide<CR>') --doesn't do anything when i press Enter ??
vim.keymap.set({ 'n' }, '<leader>fm', '<cmd>Fzf manpages<CR>', { desc = 'fzf manpages' })
vim.keymap.set({ 'n' }, '<leader>fq', '<cmd>Fzf helptags<CR>', { desc = 'fzf helptags' })

-- Ctrl-D/Ctrl-U and zL/zH scroll half a screen by default.
-- I want a little less than that.
-- also add recentering with zz
local function scroll_vertical(key)
    local lines = math.max(1, math.floor(vim.api.nvim_win_get_height(0) / 2) - 3)
    vim.cmd("normal! " .. lines .. key .. "zz")
end

local function scroll_horizontal(key)
    local cols = math.max(1, math.floor(vim.api.nvim_win_get_width(0) / 2) - 3)
    vim.cmd("normal! " .. cols .. key .. "zz")
end

vim.keymap.set("n", "<C-d>", function() scroll_vertical("\4") end)
vim.keymap.set("n", "<C-u>", function() scroll_vertical("\21") end)
vim.keymap.set("n", "zL", function() scroll_horizontal("zl") end)
vim.keymap.set("n", "zH", function() scroll_horizontal("zh") end)


-- AUTOCOMMANDS (EVENT HANDLERS)
--
-- See `:h lua-guide-autocommands`, `:h autocmd`, `:h nvim_create_autocmd()`

-- Disable search highlighting when entering insert mode
vim.api.nvim_create_autocmd('InsertEnter', {
    callback = function()
        vim.cmd.nohlsearch()
    end,
})

-- Highlight when yanking (copying) text.
-- Try it with `yap` in normal mode. See `:h vim.hl.on_yank()`
vim.api.nvim_create_autocmd('TextYankPost', {
    desc = 'Highlight when yanking (copying) text',
    callback = function()
        vim.hl.on_yank()
    end,
})

-- Restore last cursor position of previously opened file.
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
command DiffOrig vert new | set buftype=nofile | read ++edit # | 0d_ | diffthis
\ | wincmd p | diffthis
]])



-- USER COMMANDS: DEFINE CUSTOM COMMANDS
--
-- See `:h nvim_create_user_command()` and `:h user-commands`

-- Create a command `:GitBlameLine` that print the git blame for the current line
vim.api.nvim_create_user_command('GitBlameLine', function()
    local line_number = vim.fn.line('.') -- Get the current line number. See `:h line()`
    local filename = vim.api.nvim_buf_get_name(0)
    print(vim.system({ 'git', 'blame', '-L', line_number .. ',+1', filename }):wait().stdout)
end, { desc = 'Print the git blame for the current line' })


-- PLUGINS
--
-- See `:h :packadd`, `:h vim.pack`

-- Install third-party plugins via "vim.pack.add()".
vim.pack.add({
    -- Quickstart configs for LSP
    --'https://github.com/neovim/nvim-lspconfig',
    -- Fuzzy picker
    'https://github.com/ibhagwan/fzf-lua',
    -- Autocompletion
    'https://github.com/nvim-mini/mini.completion', -- better with LSP and snippets enabled, falls back to neovim omnicompletion
    -- Enhanced quickfix/loclist
    --'https://github.com/stevearc/quicker.nvim',
    -- Git integration
    --'https://github.com/lewis6991/gitsigns.nvim',
    -- Which-key
    'https://github.com/nvim-mini/mini.clue',
    -- Cmdline suggestions, autocorrect, and peeks
    'https://github.com/nvim-mini/mini.cmdline',
    -- Icons
    'https://github.com/nvim-tree/nvim-web-devicons',
    -- Statusline
    'https://github.com/nvim-lualine/lualine.nvim',
    -- Highlight current word
    'https://github.com/nvim-mini/mini.cursorword',
    -- Easily insert and delete pair characters like () [] ""
    'https://github.com/nvim-mini/mini.pairs',
    -- Surround functionality
    'https://github.com/nvim-mini/mini.surround',
    -- animated smooth scrolling
    'https://github.com/karb94/neoscroll.nvim',
    -- Colorschemes
    'https://github.com/navarasu/onedark.nvim',
    'https://github.com/rootools/darcula.nvim',
    'https://github.com/nickkadutskyi/jb.nvim',
    'https://github.com/folke/tokyonight.nvim',
})

require('fzf-lua').setup { 
    winopts = {
        preview = {
            layout = "vertical",
        }
    },
    --fzf_colors = true,
    grep = {
        hidden = true, -- show hidden files
    },
}
require('mini.completion').setup()
--require('quicker').setup {}
--require('gitsigns').setup {}
local miniclue = require('mini.clue')
miniclue.setup({
    triggers = {
        -- Leader triggers
        { mode = { 'n', 'x' }, keys = '<Leader>' },

        -- `[` and `]` keys
        { mode = 'n', keys = '[' },
        { mode = 'n', keys = ']' },

        -- Built-in completion
        { mode = 'i', keys = '<C-x>' },

        -- `g` key
        { mode = { 'n', 'x' }, keys = 'g' },

        -- Marks
        { mode = { 'n', 'x' }, keys = "'" },
        { mode = { 'n', 'x' }, keys = '`' },

        -- Registers
        { mode = { 'n', 'x' }, keys = '"' },
        { mode = { 'i', 'c' }, keys = '<C-r>' },

        -- Window commands
        { mode = 'n', keys = '<C-w>' },

        -- `z` key
        { mode = { 'n', 'x' }, keys = 'z' },

        -- My surround / operator key
        { mode = 'n', keys = 'c' },
    },

    clues = {
        -- Enhance this by adding descriptions for <Leader> mapping groups
        miniclue.gen_clues.square_brackets(),
        miniclue.gen_clues.builtin_completion(),
        miniclue.gen_clues.g(),
        miniclue.gen_clues.marks(),
        miniclue.gen_clues.registers(),
        miniclue.gen_clues.windows(),
        miniclue.gen_clues.z(),
        -- Tell mini.clue what keys exist under 'cs' so it doesn't say "+16 choices"
        { mode = 'n', keys = 'cs', desc = '+Surround' },
    },
    window = {
        config = { width = math.floor(vim.o.columns * 0.35) } -- max fit to 0.35x of the screen
    },
})
require('lualine').setup({
    options = {
        theme = 'auto',
    },
    sections = {
        lualine_a = {{'mode', fmt = function(str) return str:sub(1,1) end}},
        lualine_b = {'branch', 'diff', 'diagnostics'},
        lualine_c = {'filename'},
        lualine_x = {'encoding', 'fileformat', 'filetype'},
        lualine_y = {'progress'},
        lualine_z = {'location'}
    },
})

require('mini.pairs').setup()
require('mini.cursorword').setup({
    delay = 1000, --ms
})
require('mini.surround').setup({
    mappings = {
        add = 'csa', -- Add surrounding in Normal and Visual modes example: "ysaiw'" You Surround Add Inside Word '
        delete = 'csd', -- Delete surrounding, example: "ysd'" You Surround Delete '
        find = 'csf', -- Find surrounding (to the right)
        find_left = 'csF', -- Find surrounding (to the left)
        highlight = 'csh', -- Highlight surrounding
        replace = 'csr', -- Replace surrounding
        suffix_last = 'l', -- Suffix to search with "prev" method
        suffix_next = 'n', -- Suffix to search with "next" method
    }
})
require('mini.cmdline').setup()

require('neoscroll').setup({
    mappings = {                 -- Keys to be mapped to their corresponding default scrolling animation
        '<C-u>', '<C-d>',
        '<C-b>', '<C-f>',
        '<C-y>', '<C-e>',
        'zt', 'zz', 'zb',
    },
    duration_multiplier = 0.1,
    easing = 'linear',
})


-- COLORS
require("onedark").setup({
    style = "darker",
    transparent = false,
})
require("darcula").setup({
    transparent = false,
    styles = {
        comments = { italic = false },
        diagnostics = { italic = false },
    }
})
require("jb").setup({
    transparent = false,
})
require("tokyonight").setup({
    transparent = false,
})

vim.cmd("colorscheme tokyonight")

-- custom terminal thingy
require("terminal_toggle")

-- custom indentation thingy
require("indent_toggle")

