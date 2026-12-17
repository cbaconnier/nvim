require "nvchad.mappings"

-- add yours here

local map = vim.keymap.set

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")

map("n", "<S-p>", '"0p', { desc = "Paste from yank register" })
map("v", "<S-p>", '"0p', { desc = "Paste from yank register" })

-- inspect treesitter
map("n", "<leader>it", vim.treesitter.inspect_tree)
map("n", "<leader>i", vim.show_pos)

-- map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")
--

-- -- Copilot keymap
-- vim.api.nvim_set_keymap("i", "<C-a>", "<Plug>(copilot-suggest)", { silent = true })
-- vim.api.nvim_set_keymap("i", "<C-x>", "<Plug>(copilot-dismiss)", { silent = true })
-- vim.api.nvim_set_keymap("i", "<C-é>", "<Plug>(copilot-previous)", { silent = true })
-- vim.api.nvim_set_keymap("i", "<C-à>", "<Plug>(copilot-next)", { silent = true })

-- Memo
map("n", "<leader>?", function()
  local lines = {
    " CODE",
    "   K            signature / doc under cursor",
    "   <C-s>        signature while typing (insert mode)",
    "   gd           go to definition      <C-o> come back",
    "   grr          references",
    "   grn          rename",
    "   gra          code action",
    "   <leader>pm   phpactor menu",
    "",
    " ERRORS",
    "   ]d  [d       next / previous diagnostic",
    "   <C-w>d       full diagnostic message",
    "   <leader>ds   list all diagnostics",
    "",
    " COMPLETION",
    "   <C-Space>    open menu",
    "   <C-n> <C-p>  next / previous",
    "   <CR>         accept            <C-e> close",
    "",
    " RUN / EDIT",
    "   <leader><CR> save + run php file",
    "   <leader><BS> close output + stop the script",
    "   <C-w>o       keep only the current window",
    "   <leader>fm   format",
    "   gcc  gc      toggle comment (line / visual selection)",
    "   ggVGy        copy whole file",
    "   gx           open link under cursor (browser)",
    "   <C-e>        buffers",
    "",
    " FILES",
    "   :PhpactorMoveFile   move php file (updates namespace + references)",
    "   u                   move / rename in NvimTree (full path)",
    "   x  p                cut / paste in NvimTree",
    "   m  bmv              mark files, then move them in NvimTree",
    "   m  bd               mark files, then delete them in NvimTree",
    "   d                   delete file under cursor in NvimTree",
  }

  local width = 0
  for _, line in ipairs(lines) do
    width = math.max(width, #line)
  end

  local buf = vim.api.nvim_create_buf(false, true)
  vim.api.nvim_buf_set_lines(buf, 0, -1, false, lines)
  vim.bo[buf].modifiable = false
  vim.bo[buf].bufhidden = "wipe"

  vim.api.nvim_open_win(buf, true, {
    relative = "editor",
    width = width + 2,
    height = #lines,
    row = math.floor((vim.o.lines - #lines) / 2),
    col = math.floor((vim.o.columns - width - 2) / 2),
    style = "minimal",
    border = "rounded",
    title = " Memo ",
    title_pos = "center",
  })

  for _, key in ipairs { "q", "<Esc>", "<leader>?" } do
    map("n", key, "<cmd>close<CR>", { buffer = buf, nowait = true })
  end
end, { desc = "Shortcuts memo" })

-- Telescope live grep args
vim.keymap.set("n", "<leader>fg", function()
  require("telescope").extensions.live_grep_args.live_grep_args()
end, { desc = "Live grep with args" })

-- neotest keymap
vim.keymap.set("n", "<leader>tt", function()
  require("neotest").run.run()
end, { desc = "Run nearest test" })

vim.keymap.set("n", "<leader>tf", function()
  require("neotest").run.run(vim.fn.expand "%")
end, { desc = "Run file tests" })

vim.keymap.set("n", "<leader>to", function()
  require("neotest").output.open { enter = true }
end, { desc = "Open test output" })

vim.keymap.set("n", "<leader>ts", function()
  require("neotest").summary.toggle()
end, { desc = "Toggle test summary" })

-- Obsidian keymaps
vim.keymap.set("n", "<leader>of", "<cmd>Obsidian quick_switch<cr>", { desc = "Obsidian find note" })
vim.keymap.set("n", "<leader>os", "<cmd>Obsidian search<cr>", { desc = "Obsidian search" })
vim.keymap.set("n", "<leader>od", "<cmd>Obsidian today<cr>", { desc = "Obsidian today's note" })
vim.keymap.set("n", "<leader>oD", function()
  vim.ui.input({ prompt = "Date (YYYY-MM-DD): " }, function(input)
    if input and input ~= "" then
      vim.cmd("Obsidian today " .. input)
    end
  end)
end, { desc = "Obsidian note for date" })
vim.keymap.set("n", "<leader>on", "<cmd>Obsidian new<cr>", { desc = "Obsidian new note" })
vim.keymap.set("n", "<leader>ot", "<cmd>Obsidian template<cr>", { desc = "Obsidian insert template" })
vim.keymap.set("n", "<leader>oe", function()
  require("nvim-tree.api").tree.open { path = vim.fn.expand "~/Documents/obsidian" }
end, { desc = "Obsidian file explorer" })

-- Git keymaps
vim.keymap.del("n", "<leader>gt")
vim.keymap.del("n", "<leader>cm")

map("n", "<leader>gs", "<cmd>Telescope git_status<CR>", { desc = "Git status" })
map("n", "<leader>gc", "<cmd>Telescope git_commits<CR>", { desc = "Git commits (history)" })

map("n", "<leader>gh", "<cmd>Telescope git_bcommits<CR>", { desc = "Git file history (current file)" })
map("v", "<leader>gh", "<cmd>Telescope git_bcommits_range<CR>", { desc = "Git history of selected lines" })

map("n", "<leader>gd", function()
  require("gitsigns").diffthis "HEAD"
end, { desc = "Git diff current file (vs last commit)" })

map("n", "<leader>gb", function()
  require("gitsigns").blame_line { full = true }
end, { desc = "Git blame line" })

map("n", "<leader>gB", function()
  require("gitsigns").toggle_current_line_blame()
end, { desc = "Toggle git blame virtual text" })

-- Copy file name / path
map("n", "<leader>fn", function()
  vim.fn.setreg("+", vim.fn.expand "%:t")
end, { desc = "Copy file name" })

map("n", "<leader>fp", function()
  vim.fn.setreg("+", vim.fn.expand "%")
end, { desc = "Copy relative path" })

map("n", "<leader>fP", function()
  vim.fn.setreg("+", vim.fn.expand "%:p")
end, { desc = "Copy absolute path" })

-- Resize splits
map("n", "<A-h>", function()
  require("smart-splits").resize_left()
end, { desc = "Resize window left" })
map("n", "<A-j>", function()
  require("smart-splits").resize_down()
end, { desc = "Resize window down" })
map("n", "<A-k>", function()
  require("smart-splits").resize_up()
end, { desc = "Resize window up" })
map("n", "<A-l>", function()
  require("smart-splits").resize_right()
end, { desc = "Resize window right" })

-- Remove default new buffer keymap
vim.keymap.del("n", "<leader>b")

-- Buffer keymaps
map("n", "<leader>bn", "<cmd>enew<CR>", { desc = "New buffer" })

map("n", "<leader>bo", function()
  local current = vim.api.nvim_get_current_buf()

  for _, buf in ipairs(vim.api.nvim_list_bufs()) do
    if buf ~= current and vim.api.nvim_buf_is_loaded(buf) and not vim.bo[buf].modified then
      vim.api.nvim_buf_delete(buf, { force = false })
    end
  end
end, { desc = "Close all buffers except current" })

map("n", "<leader>bd", "<cmd>bd<CR>", { desc = "Delete buffer (:bd)" })

-- Close buffer and window
map("n", "<leader>bq", function()
  local buf = vim.api.nvim_get_current_buf()
  local only_window_with_buf = #vim.fn.win_findbuf(buf) == 1
  local real_wins = vim.tbl_filter(function(w)
    local b = vim.api.nvim_win_get_buf(w)
    return vim.api.nvim_win_get_config(w).relative == "" and vim.bo[b].filetype ~= "NvimTree"
  end, vim.api.nvim_list_wins())

  if #real_wins > 1 then
    vim.cmd "close"
    -- only wipe the buffer if no other window still shows it
    if only_window_with_buf then
      pcall(vim.api.nvim_buf_delete, buf, {})
    end
  else
    -- only real window left: fall back to switching buffer, like <leader>x
    require("nvchad.tabufline").close_buffer(buf)
  end
end, { desc = "Close window and buffer" })

-- Open buffer and use <c-d> to close them
local builtin = require "telescope.builtin"
local action_state = require "telescope.actions.state"
vim.keymap.set("n", "<C-e>", function()
  builtin.buffers({
    initial_mode = "normal",
    attach_mappings = function(prompt_bufnr, map)
      local delete_buf = function()
        local current_picker = action_state.get_current_picker(prompt_bufnr)
        current_picker:delete_selection(function(selection)
          vim.api.nvim_buf_delete(selection.bufnr, { force = true })
        end)
      end

      map("n", "<c-d>", delete_buf)

      return true
    end,
  }, {
    sort_lastused = true,
    sort_mru = true,
    theme = "dropdown",
  })
end)
