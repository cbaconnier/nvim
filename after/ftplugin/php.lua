vim.bo.commentstring = "// %s"

-- 4-space indent
vim.bo.expandtab = true
vim.bo.shiftwidth = 4
vim.bo.tabstop = 4
vim.bo.softtabstop = 4

-- Save and run the current file (code_runner.nvim), output in a bottom split
vim.keymap.set("n", "<leader><CR>", "<cmd>RunFile<CR>", { buffer = true, desc = "PHP run current file" })
vim.keymap.set("n", "<leader><BS>", "<cmd>RunClose<CR>", { buffer = true, desc = "PHP close output and stop script" })
