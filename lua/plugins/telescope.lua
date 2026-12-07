return {{
    'nvim-telescope/telescope.nvim',
    tag = 'v0.2.2',
    lazy = true,
    dependencies = {
        {'nvim-lua/plenary.nvim'},
        {
            "nvim-telescope/telescope-live-grep-args.nvim",
            version = "^1.0.0",
        }
    },
    keys = {
        { '<C-p>', function()
            require('telescope.builtin').find_files({ find_command = {'rg', '--files', '--hidden', '-g', '!.git'} })
        end, desc = 'Find files' },
        { '<M-p>', function()
            require('telescope.builtin').find_files({ no_ignore = true })
        end, desc = 'Find files (no ignore)' },
        { '<leader>s', function()
            require('telescope.builtin').live_grep({
            additional_args = { "--hidden", "-g", "!.git" }})
        end, desc = 'Live grep' },
        { '<leader>p', function() require('telescope.builtin').buffers() end, desc = 'Buffers' },
        { '<leader>m', function() require('telescope.builtin').lsp_document_symbols() end, desc = 'LSP document symbols' },
    },
    config = function()
        local actions = require("telescope.actions")
        require("telescope").setup({
            defaults = {
                mappings = {
                    i = { ["<esc>"] = actions.close },
                },
            },
        })
        require("telescope").load_extension("live_grep_args")
    end
}}
