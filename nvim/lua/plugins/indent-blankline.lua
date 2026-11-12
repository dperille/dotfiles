return {
    { -- Add indentation guides even on blank lines
        'lukas-reineke/indent-blankline.nvim',
        main = 'ibl',
        opts = {},
        config = function(_, opts)
            require("ibl").setup(opts)

            -- Don't draw guides over closed folds; they'd cover the start of the fold text
            local hooks = require("ibl.hooks")
            hooks.register(hooks.type.SKIP_LINE, function(_, bufnr, row)
                return require("ibl.utils").get_foldclosed(bufnr, row + 1) ~= -1
            end)
        end,
    },
}
