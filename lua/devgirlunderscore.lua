vim.opt.number = true
vim.opt.relativenumber = true

vim.opt.undofile = true

--
-- LSP CUSTOM KEYBINDING + AUTOFMT ON SAVE
--
vim.api.nvim_create_autocmd("LspAttach", {
    group = vim.api.nvim_create_augroup("lsp", { clear = true }),
    callback = function(args)
        local opts = { buffer = args.buffer }

        -- Jump to definition
        vim.keymap.set('n', 'gd', vim.lsp.buf.definition, opts)

        -- Symbol information
        vim.keymap.set('n', 'K', vim.lsp.buf.hover, opts)

        -- Rename all refs of the current symbol
        vim.keymap.set('n', '<leader>rn', vim.lsp.buf.rename, opts)

        -- Auto fmt
        vim.api.nvim_create_autocmd("BufWritePre", {
            buffer = args.buf,
            callback = function()
                vim.lsp.buf.format { async = false, id = args.data.client_id }
            end
        })
    end,
})

--
-- Costum VIM keymapping
--

vim.g.mapleader = " "

vim.keymap.set({ 'i', 'n', 'v' }, '<A-h>', function() vim.cmd('wincmd h') end, { noremap = true, silent = true })
vim.keymap.set({ 'i', 'n', 'v' }, '<A-j>', function() vim.cmd('wincmd j') end, { noremap = true, silent = true })
vim.keymap.set({ 'i', 'n', 'v' }, '<A-k>', function() vim.cmd('wincmd k') end, { noremap = true, silent = true })
vim.keymap.set({ 'i', 'n', 'v' }, '<A-l>', function() vim.cmd('wincmd l') end, { noremap = true, silent = true })

vim.keymap.set('n', '<right>', function() vim.cmd('tabnext') end)
vim.keymap.set('n', '<left>', function() vim.cmd('tabprev') end)

vim.keymap.set('n', '<leader>e', function() vim.cmd('Neotree') end)

--
-- LAZY PLUGIN MANAGER --
--
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
    vim.fn.system({
        "git",
        "clone",
        "--filter=blob:none",
        "https://github.com/folke/lazy.nvim.git",
        "--branch=stable",
        lazypath,
    })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
    {
        "https://github.com/junegunn/fzf.vim",
        dependencies = {
            "https://github.com/junegunn/fzf",
        },
        keys = {
            { "<Leader><Leader>", "<Cmd>Files<CR>",   desc = "Find files" },
            { "<Leader>,",        "<Cmd>Buffers<CR>", desc = "Find buffers" },
            { "<Leader>/",        "<Cmd>Rg<CR>",      desc = "Search project" },
        },
    },
    {
        "nvim-neo-tree/neo-tree.nvim",
        branch = "v3.x",
        dependencies = {
            "nvim-lua/plenary.nvim",
            "MunifTanjim/nui.nvim",
            "nvim-tree/nvim-web-devicons", -- optional, but recommended
        },
        lazy = false,                      -- neo-tree will lazily load itself
        config = function()
            require("neo-tree").setup({
                filesystem = {
                    filtered_items = {
                        hide_dotfiles = false,
                        hide_gitignored = false,
                        hide_ignored = false,
                        hide_hidden = false,
                    }
                }
            })
        end
    },
    {
        "https://github.com/windwp/nvim-autopairs",
        event = "InsertEnter", -- Only load when you enter Insert mode
        config = function()
            require("nvim-autopairs").setup()
        end,
    },
    {
        "https://github.com/numToStr/Comment.nvim",
        event = "VeryLazy", -- Special lazy.nvim event for things that can load later and are not important for the initial UI
        config = function()
            require("Comment").setup()
        end,
    },
    {
        "https://github.com/tpope/vim-sleuth",
        event = { "BufReadPost", "BufNewFile" }, -- Load after your file content
    },
    {
        "https://github.com/VonHeikemen/lsp-zero.nvim",
        dependencies = {
            "https://github.com/williamboman/mason.nvim",
            "https://github.com/williamboman/mason-lspconfig.nvim",
            "https://github.com/neovim/nvim-lspconfig",
            "https://github.com/hrsh7th/cmp-nvim-lsp",
            "https://github.com/hrsh7th/nvim-cmp",
            "https://github.com/L3MON4D3/LuaSnip",
        },
        config = function()
            local lsp_zero = require('lsp-zero')

            lsp_zero.on_attach(function(client, bufnr)
                lsp_zero.default_keymaps({ buffer = bufnr })
            end)

            require("mason").setup()
            require("mason-lspconfig").setup({
                ensure_installed = {
                    -- See https://github.com/neovim/nvim-lspconfig/blob/master/doc/server_configurations.md
                    "clangd",
                    "html",
                    "jsonls",
                    "eslint",
                    "oxfmt",
                    "oxlint",
                    "lua_ls"
                },
                handlers = {
                    lsp_zero.default_setup,
                },
            })
        end,
    },
    {
        "https://github.com/nvim-lualine/lualine.nvim",
        event = "VeryLazy",
        config = function()
            require("lualine").setup()
        end,
    },
    {
        "olimorris/persisted.nvim",
        lazy = false,
        opts = {
            autostart = true,
            autoload = true
        },
    }
})
