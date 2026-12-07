-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
local map = vim.keymap.set

-- don't clobber the yank register with single-char deletes
map({ "n", "x" }, "x", '"_x', { desc = "Delete char (no yank)" })

-- increment / decrement (craftzdog)
map("n", "+", "<C-a>", { desc = "Increment number" })
map("n", "-", "<C-x>", { desc = "Decrement number" })
