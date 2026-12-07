-- First line =================================================================

local keymap = vim.keymap.set

-- Ignore spacebar in normal mode =============================================

vim.keymap.set({ "n", "v" }, "<Space>", "<Nop>", { silent = true })

-- Most of the keybinds =======================================================

vim.keymap.set('i', '<C-BS>', '<C-w>', { desc = 'Borrar palabra anterior' })
vim.keymap.set('n', '<C-BS>', 'db', { desc = 'Borrar palabra anterior' })
vim.keymap.set('i', '<C-Del>', '<C-o>dw', { desc = 'Borrar palabra siguiente' })
vim.keymap.set('n', '<C-Del>', 'dw', { desc = 'Borrar palabra siguiente' })

-- save, save and quit, quit without saving. ==================================

keymap("n", "<leader>w", "<cmd>w<CR>", { desc = "Guardar archivo" })
keymap("n", "<leader>x", "<cmd>x<CR>", { desc = "Guardar archivo y cerrar ventana" })
keymap("n", "<leader>q", "<cmd>q!<CR>", { desc = "Cerrar ventana sin guardar" })

-- END ========================================================================
