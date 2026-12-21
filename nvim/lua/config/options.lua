---- Searching behavior
-- Case-insensitive unless search includes upper-case
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- Highlight all search results
vim.opt.hlsearch = true

-- Jumps to result as you type, not after enter
vim.opt.incsearch = true


---- Line display format
-- Show absolute number on current line & relative for all others
vim.opt.number = true
vim.opt.relativenumber = true

-- Set width of line number column
vim.opt.numberwidth = 2

-- Always show sign column
vim.opt.signcolumn = "yes"

-- Number of lines to keep above/below cursor
vim.opt.scrolloff = 10

-- Number of columns to keep to the left/right of cursor
vim.opt.sidescrolloff = 8

-- Highlight current line
vim.opt.cursorline = true

-- Wrap long lines to fit the window + don't break inside words + match indent on wrap
vim.opt.wrap = true
vim.opt.linebreak = true
vim.opt.breakindent = true


---- Tab spacing behavior
-- Use spaces instead of tabs
vim.opt.expandtab = true

-- Use 4 spaces for each indentation level
vim.opt.shiftwidth = 4

-- Use 4 spaces for each tab character
vim.opt.tabstop = 4

-- Enable smart indent
vim.opt.smartindent = true

-- Use the indent from the previous line
vim.opt.autoindent = true

-- Override for .js/.ts/etc
-- vim.api.nvim_create_autocmd("FileType", {
--   pattern = { "javascript", "typescript", "javascriptreact", "typescriptreact" },
--   callback = function()
--     vim.bo.shiftwidth = 2
--     vim.bo.tabstop = 2
--   end,
-- })


---- Misc
vim.opt.termguicolors = true

-- Sync clipboard between OS and Neovim -- scheduled after `UiEnter` because it can increase startup-time
vim.schedule(function()
    vim.o.clipboard = 'unnamedplus'
end)

-- If performing an operation that would fail due to unsaved changes in the buffer (like `:q`), instead raise a dialog asking if you wish to save the current file(s)
vim.o.confirm = true

-- Render closed folds as full-width divider w/ line count & enclosing function/class of line below it
---- Runs once per fold; v:lua.function() can only see global/module functions, so this goes on _G
function _G.fold_text()
    local label = (vim.v.foldend - vim.v.foldstart + 1) .. " lines "
    local ok, node = pcall(vim.treesitter.get_node, { pos = { vim.v.foldend, 0 } })
    while ok and node do
        local kind = node:type()
        -- Each TS grammar names these differently => match on parts of names covers ~all
        if (kind:find("function") or kind:find("method") or kind:find("class")) and not kind:find("call") then
            label = label .. "· " .. vim.trim(vim.fn.getline(node:start() + 1)) .. " "
            break
        end
        node = node:parent()
    end
    -- Specify highlight groups
    return { { "──────────── ", "Folded" }, { label, "FoldedLabel" } }
end
vim.opt.foldtext = "v:lua.fold_text()"
vim.opt.fillchars:append({ fold = "─" })
