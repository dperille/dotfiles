return {
    {
        "Mofiqul/vscode.nvim",
        config = function()
            vim.cmd.colorscheme("vscode")

            -- Brighter line numbers
            vim.api.nvim_set_hl(0, "LineNr", { fg = "#ffffff", bold = false })
            vim.api.nvim_set_hl(0, "CursorLineNr", { fg = "#66aef2", bold = true })

            -- Cursor line
            vim.api.nvim_set_hl(0, "CursorLine", { bg = "#333355" })

            -- Collapsed folds (eg unchanged regions in diffview)
            vim.api.nvim_set_hl(0, "Folded", { fg = "#8a8a8a", bg = "#c8c8c8" })
            vim.api.nvim_set_hl(0, "FoldedLabel", { fg = "#6a1b9a", bg = "#c8c8c8", bold = true, italic = true })

            -- Float windows (eg hover)
            vim.api.nvim_set_hl(0, 'NormalFloat', { bg = '#37124a' })
        end
    },
    {
        "xiyaowong/transparent.nvim",
        lazy = false,
        config = function()
            require("transparent").setup({})
        end
    }
}
