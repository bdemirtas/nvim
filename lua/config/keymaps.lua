local map = vim.keymap.set
map("v", "<leader>p", "_dP", { desc = "Paste without yanking" })

-- Stay in indent mode
map("v", "<", "<gv")
map("v", ">", ">gv")
map("n", "<", "<<")
map("n", ">", ">>")
