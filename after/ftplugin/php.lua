vim.bo.commentstring = "// %s"

-- Save and run the current file (code_runner.nvim), output in a bottom split
vim.keymap.set("n", "<leader><CR>", "<cmd>RunFile<CR>", { buffer = true, desc = "PHP run current file" })
vim.keymap.set("n", "<leader><BS>", "<cmd>RunClose<CR>", { buffer = true, desc = "PHP close output and stop script" })
