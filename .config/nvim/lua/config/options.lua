-- Global =====================================================================

vim.g.mapleader = " "
vim.g.maplocalleader = " "
vim.cmd("syntax off")

-- Visual =====================================================================

vim.opt.cursorline = false    -- 
vim.opt.termguicolors = true  -- Enables the use of 24 colors instead of the termianl ones
vim.opt.scrolloff = 4          -- Lines before the border X
vim.opt.sidescrolloff = 16     -- Lines before the border Y
vim.opt.wrap = false           -- Makes the rows fold
vim.opt.showmode = true        -- Hides "-- INSERT --"
vim.opt.cmdheight = -0          -- Hides the whole bar

-- Format =====================================================================

vim.opt.shiftwidth = 2         -- Size of the auto-indent
vim.opt.softtabstop = 2        -- Size of manual indent with tab
vim.opt.expandtab = true       -- Comverts tabs into real spaces
vim.opt.smartindent = true     -- Indents new rows when needed
vim.opt.tabstop = 2            -- Size of tab in spaces

-- Search =====================================================================

vim.opt.ignorecase = true      -- Disables case sensibility on search
vim.opt.smartcase = true       -- Unless you use a Uppercase character
vim.opt.hlsearch = true        -- Highlight search
vim.opt.incsearch = true       -- Search while writing

-- Splits =====================================================================

vim.opt.splitright = true      -- Sets default split direction to right
vim.opt.splitbelow = true      -- Sets default split direction to bottom

-- change later ===============================================================

vim.opt.mouse = "a"               -- Enables mouse in all modes
vim.opt.clipboard = "unnamedplus" -- Share clipboard with host
vim.opt.undofile = true           -- Writes undo history to disk
vim.opt.swapfile = false          -- Disables swapfiles
vim.opt.backup = false            -- Disables backups on write
vim.opt.updatetime = 250          -- Faster most better*
vim.opt.timeoutlen = 500          -- Time to complete keybinds once started

-- END ========================================================================
