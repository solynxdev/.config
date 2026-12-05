-- System clipboard
vim.keymap.set({ "n", "v" }, "<C-c>", '"+y', { desc = "Copy to clipboard" })
vim.keymap.set({ "n", "v" }, "<C-v>", '"+p', { desc = "Paste from clipboard" })
vim.keymap.set("i", "<C-v>", "<C-r>+", { desc = "Paste from clipboard" })

-- Undo & Redo
vim.keymap.set({ "n", "i" }, "<C-z>", "u", { desc = "Undo" })
vim.keymap.set({ "n", "i" }, "<C-Z>", "r", { desc = " Redo" })

-- explorer
vim.keymap.set("n", "<Tab>", "", { desc = "Toggle Explorer" })

-- terminal
vim.keymap.set("", "<C-E>", "", { desc = "Spawn a terminal" })
