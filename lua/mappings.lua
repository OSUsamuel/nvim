require "nvchad.mappings"

-- add yours here

local map = vim.keymap.set

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")

-- map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")
local term = require("nvchad.term")

-- create a keymap to toggle terminal
vim.keymap.set("n", "<leader>h", function()
  term.toggle { pos = "sp", id = "myterm", cmd = "source ~/.venvs/global/bin/activate" }
end, { noremap = true, silent = true, desc = "Run global script" })

